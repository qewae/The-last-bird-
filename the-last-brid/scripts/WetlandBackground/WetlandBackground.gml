function WetlandFarOrigin(_layer_x)
{
    // Keep the inlet's old position in camera space: 7660 * 0.6.
    return _layer_x - 3016;
}

function WetlandHorizonOrigin(_camera_x)
{
    // Match the wetland source at the inlet anchor, then scroll at 0.18.
    return _camera_x - (6516 + round((_camera_x - 8750) * 0.18));
}

function WetlandStageForDay(_day)
{
    return _day <= 2 ? 0 : (_day <= 4 ? 1 : (_day <= 6 ? 2 : 3));
}

function WetlandState()
{
    return {phase: ForestWindPhase(), stage: WetlandStageForDay(global.day)};
}

function WetlandStripRange(_view, _origin)
{
    return [max(0, floor((_view[0] - _origin) / 1000)),
        min(14, floor((_view[0] + _view[2] - 1 - _origin) / 1000))];
}

function WetlandView()
{
    var _cam = view_camera[0];
    if (_cam == -1) return MidgroundChunksView();
    return [camera_get_view_x(_cam), camera_get_view_y(_cam),
        camera_get_view_width(_cam), camera_get_view_height(_cam)];
}

function WetlandPrepare()
{
    if (!ForestWindActive()) return;
    var _state = WetlandState();
    var _key = _state.phase * 4 + _state.stage;
    // A phase/stage owns one bounded resident set. Camera movement does not
    // upload or flush pages; only entry, phase/stage changes and exit do so.
    if (variable_global_exists("wetland_resident_state")
        && global.wetland_resident_state == _key) return;
    static _phases = ["D", "M", "N"];
    var _groups = ["Wetland_" + _phases[_state.phase] + string(_state.stage + 1)];
    if (_state.stage < 3) array_push(_groups, "WetlandWind_" + string(_state.stage + 1));
    var _needed = [];
    for (var _group = 0; _group < array_length(_groups); ++_group)
    {
        // Prefetch/flush take native page IDs, not sprite texture-entry pointers.
        var _pages = texturegroup_get_textures(_groups[_group]);
        for (var _i = 0; _i < array_length(_pages); ++_i)
        {
            var _texture = _pages[_i];
            if (!array_contains(_needed, _texture)) array_push(_needed, _texture);
        }
    }
    WetlandRetainTextures(_needed);
    global.wetland_resident_state = _key;
}

function WetlandRetainTextures(_needed)
{
    if (!variable_global_exists("wetland_visible_textures")) global.wetland_visible_textures = [];
    var _previous = global.wetland_visible_textures;
    for (var _i = 0; _i < array_length(_needed); ++_i)
        if (!array_contains(_previous, _needed[_i])) texture_prefetch(_needed[_i]);
    for (var _i = 0; _i < array_length(_previous); ++_i)
        if (!array_contains(_needed, _previous[_i])) texture_flush(_previous[_i]);
    global.wetland_visible_textures = _needed;
    if (array_length(_needed) == 0) global.wetland_resident_state = -1;
}

function WetlandDrawPlane(_plane, _origin_x, _origin_y)
{
    var _state = WetlandState();
    var _view = WetlandView();
    var _range = WetlandStripRange(_view, _origin_x);
    var _strips = WetlandColours()[_state.phase * 4 + _state.stage][_plane];
    var _owner = instance_find(obj_BackGroundMovement, 0);
    var _clock = instance_exists(_owner) ? ((current_time - _owner.wind_started) / 1000) mod 30 : 0;
    var _wind = _plane < 3 && _state.stage < 3 && shader_is_compiled(sh_WetlandWind) && shader_current() == -1
        && ((_clock >= 2 && _clock < 8.8) || (_clock >= 16 && _clock < 24.3));
    var _filter = gpu_get_texfilter();
    gpu_set_texfilter(false);
    if (_wind)
    {
        var _masks = WetlandMasks()[_state.stage][_plane];
        var _sampler = shader_get_sampler_index(sh_WetlandWind, "u_mask");
        var _base_location = shader_get_uniform(sh_WetlandWind, "u_base");
        var _mask_location = shader_get_uniform(sh_WetlandWind, "u_mask_rect");
        var _x_location = shader_get_uniform(sh_WetlandWind, "u_world_x");
        shader_set(sh_WetlandWind);
        shader_set_uniform_f(shader_get_uniform(sh_WetlandWind, "u_clock"), _clock);
        shader_set_uniform_f(shader_get_uniform(sh_WetlandWind, "u_strength"), 0.65 + 0.175 * _plane);
    }
    for (var _i = _range[0]; _i <= _range[1]; ++_i)
    {
        var _sprite = _strips[_i];
        if (_wind)
        {
            var _uv = sprite_get_uvs(_sprite, 0);
            var _mask_uv = sprite_get_uvs(_masks[_i], 0);
            shader_set_uniform_f(_base_location, _uv[0], _uv[1], _uv[2], _uv[3]);
            shader_set_uniform_f(_mask_location, _mask_uv[0], _mask_uv[1], _mask_uv[2], _mask_uv[3]);
            shader_set_uniform_f(_x_location, _i * 1000);
            texture_set_stage(_sampler, sprite_get_texture(_masks[_i], 0));
        }
        draw_sprite_part(_sprite, 0, 8, 0, 1000, sprite_get_height(_sprite), _origin_x + _i * 1000, _origin_y);
    }
    if (_wind) shader_reset();
    gpu_set_texfilter(_filter);
}

function WetlandDrawRow(_row, _middle)
{
    if (!ForestWindActive() || shader_current() != -1) return false;
    var _view = WetlandView();
    var _origin = _row.x;
    if (_middle) _origin += round((1 - _row.scenery_scroll_factor) * _view[0]);
    WetlandDrawPlane(_middle ? 1 : 2, _origin, _row.y);
    if (!_middle)
    {
        var _phase = ForestWindPhase();
        var _pond = [spr_ForestPondLoop_D, spr_ForestPondLoop_M, spr_ForestPondLoop_N][_phase];
        draw_sprite_ext(_pond, floor(current_time * 0.008) mod 12, _origin + 10378,
            _row.y + 1212, 1, 1, 0, _row.image_blend, _row.image_alpha);
    }
    return true;
}

function WetlandColours() {
    static _rows = [[[spr_Wetland_D1_0_00, spr_Wetland_D1_0_01, spr_Wetland_D1_0_02, spr_Wetland_D1_0_03, spr_Wetland_D1_0_04, spr_Wetland_D1_0_05, spr_Wetland_D1_0_06, spr_Wetland_D1_0_07, spr_Wetland_D1_0_08, spr_Wetland_D1_0_09, spr_Wetland_D1_0_10, spr_Wetland_D1_0_11, spr_Wetland_D1_0_12, spr_Wetland_D1_0_13, spr_Wetland_D1_0_14],
[spr_Wetland_D1_1_00, spr_Wetland_D1_1_01, spr_Wetland_D1_1_02, spr_Wetland_D1_1_03, spr_Wetland_D1_1_04, spr_Wetland_D1_1_05, spr_Wetland_D1_1_06, spr_Wetland_D1_1_07, spr_Wetland_D1_1_08, spr_Wetland_D1_1_09, spr_Wetland_D1_1_10, spr_Wetland_D1_1_11, spr_Wetland_D1_1_12, spr_Wetland_D1_1_13, spr_Wetland_D1_1_14],
[spr_Wetland_D1_2_00, spr_Wetland_D1_2_01, spr_Wetland_D1_2_02, spr_Wetland_D1_2_03, spr_Wetland_D1_2_04, spr_Wetland_D1_2_05, spr_Wetland_D1_2_06, spr_Wetland_D1_2_07, spr_Wetland_D1_2_08, spr_Wetland_D1_2_09, spr_Wetland_D1_2_10, spr_Wetland_D1_2_11, spr_Wetland_D1_2_12, spr_Wetland_D1_2_13, spr_Wetland_D1_2_14],
[spr_WetlandHorizon_D1_00, spr_WetlandHorizon_D1_01, spr_WetlandHorizon_D1_02, spr_WetlandHorizon_D1_03, spr_WetlandHorizon_D1_04, spr_WetlandHorizon_D1_05, spr_WetlandHorizon_D1_06, spr_WetlandHorizon_D1_07, spr_WetlandHorizon_D1_08, spr_WetlandHorizon_D1_09, spr_WetlandHorizon_D1_10, spr_WetlandHorizon_D1_11, spr_WetlandHorizon_D1_12, spr_WetlandHorizon_D1_13, spr_WetlandHorizon_D1_14]],
[[spr_Wetland_D2_0_00, spr_Wetland_D2_0_01, spr_Wetland_D2_0_02, spr_Wetland_D2_0_03, spr_Wetland_D2_0_04, spr_Wetland_D2_0_05, spr_Wetland_D2_0_06, spr_Wetland_D2_0_07, spr_Wetland_D2_0_08, spr_Wetland_D2_0_09, spr_Wetland_D2_0_10, spr_Wetland_D2_0_11, spr_Wetland_D2_0_12, spr_Wetland_D2_0_13, spr_Wetland_D2_0_14],
[spr_Wetland_D2_1_00, spr_Wetland_D2_1_01, spr_Wetland_D2_1_02, spr_Wetland_D2_1_03, spr_Wetland_D2_1_04, spr_Wetland_D2_1_05, spr_Wetland_D2_1_06, spr_Wetland_D2_1_07, spr_Wetland_D2_1_08, spr_Wetland_D2_1_09, spr_Wetland_D2_1_10, spr_Wetland_D2_1_11, spr_Wetland_D2_1_12, spr_Wetland_D2_1_13, spr_Wetland_D2_1_14],
[spr_Wetland_D2_2_00, spr_Wetland_D2_2_01, spr_Wetland_D2_2_02, spr_Wetland_D2_2_03, spr_Wetland_D2_2_04, spr_Wetland_D2_2_05, spr_Wetland_D2_2_06, spr_Wetland_D2_2_07, spr_Wetland_D2_2_08, spr_Wetland_D2_2_09, spr_Wetland_D2_2_10, spr_Wetland_D2_2_11, spr_Wetland_D2_2_12, spr_Wetland_D2_2_13, spr_Wetland_D2_2_14],
[spr_WetlandHorizon_D2_00, spr_WetlandHorizon_D2_01, spr_WetlandHorizon_D2_02, spr_WetlandHorizon_D2_03, spr_WetlandHorizon_D2_04, spr_WetlandHorizon_D2_05, spr_WetlandHorizon_D2_06, spr_WetlandHorizon_D2_07, spr_WetlandHorizon_D2_08, spr_WetlandHorizon_D2_09, spr_WetlandHorizon_D2_10, spr_WetlandHorizon_D2_11, spr_WetlandHorizon_D2_12, spr_WetlandHorizon_D2_13, spr_WetlandHorizon_D2_14]],
[[spr_Wetland_D3_0_00, spr_Wetland_D3_0_01, spr_Wetland_D3_0_02, spr_Wetland_D3_0_03, spr_Wetland_D3_0_04, spr_Wetland_D3_0_05, spr_Wetland_D3_0_06, spr_Wetland_D3_0_07, spr_Wetland_D3_0_08, spr_Wetland_D3_0_09, spr_Wetland_D3_0_10, spr_Wetland_D3_0_11, spr_Wetland_D3_0_12, spr_Wetland_D3_0_13, spr_Wetland_D3_0_14],
[spr_Wetland_D3_1_00, spr_Wetland_D3_1_01, spr_Wetland_D3_1_02, spr_Wetland_D3_1_03, spr_Wetland_D3_1_04, spr_Wetland_D3_1_05, spr_Wetland_D3_1_06, spr_Wetland_D3_1_07, spr_Wetland_D3_1_08, spr_Wetland_D3_1_09, spr_Wetland_D3_1_10, spr_Wetland_D3_1_11, spr_Wetland_D3_1_12, spr_Wetland_D3_1_13, spr_Wetland_D3_1_14],
[spr_Wetland_D3_2_00, spr_Wetland_D3_2_01, spr_Wetland_D3_2_02, spr_Wetland_D3_2_03, spr_Wetland_D3_2_04, spr_Wetland_D3_2_05, spr_Wetland_D3_2_06, spr_Wetland_D3_2_07, spr_Wetland_D3_2_08, spr_Wetland_D3_2_09, spr_Wetland_D3_2_10, spr_Wetland_D3_2_11, spr_Wetland_D3_2_12, spr_Wetland_D3_2_13, spr_Wetland_D3_2_14],
[spr_WetlandHorizon_D3_00, spr_WetlandHorizon_D3_01, spr_WetlandHorizon_D3_02, spr_WetlandHorizon_D3_03, spr_WetlandHorizon_D3_04, spr_WetlandHorizon_D3_05, spr_WetlandHorizon_D3_06, spr_WetlandHorizon_D3_07, spr_WetlandHorizon_D3_08, spr_WetlandHorizon_D3_09, spr_WetlandHorizon_D3_10, spr_WetlandHorizon_D3_11, spr_WetlandHorizon_D3_12, spr_WetlandHorizon_D3_13, spr_WetlandHorizon_D3_14]],
[[spr_Wetland_D4_0_00, spr_Wetland_D4_0_01, spr_Wetland_D4_0_02, spr_Wetland_D4_0_03, spr_Wetland_D4_0_04, spr_Wetland_D4_0_05, spr_Wetland_D4_0_06, spr_Wetland_D4_0_07, spr_Wetland_D4_0_08, spr_Wetland_D4_0_09, spr_Wetland_D4_0_10, spr_Wetland_D4_0_11, spr_Wetland_D4_0_12, spr_Wetland_D4_0_13, spr_Wetland_D4_0_14],
[spr_Wetland_D4_1_00, spr_Wetland_D4_1_01, spr_Wetland_D4_1_02, spr_Wetland_D4_1_03, spr_Wetland_D4_1_04, spr_Wetland_D4_1_05, spr_Wetland_D4_1_06, spr_Wetland_D4_1_07, spr_Wetland_D4_1_08, spr_Wetland_D4_1_09, spr_Wetland_D4_1_10, spr_Wetland_D4_1_11, spr_Wetland_D4_1_12, spr_Wetland_D4_1_13, spr_Wetland_D4_1_14],
[spr_Wetland_D4_2_00, spr_Wetland_D4_2_01, spr_Wetland_D4_2_02, spr_Wetland_D4_2_03, spr_Wetland_D4_2_04, spr_Wetland_D4_2_05, spr_Wetland_D4_2_06, spr_Wetland_D4_2_07, spr_Wetland_D4_2_08, spr_Wetland_D4_2_09, spr_Wetland_D4_2_10, spr_Wetland_D4_2_11, spr_Wetland_D4_2_12, spr_Wetland_D4_2_13, spr_Wetland_D4_2_14],
[spr_WetlandHorizon_D4_00, spr_WetlandHorizon_D4_01, spr_WetlandHorizon_D4_02, spr_WetlandHorizon_D4_03, spr_WetlandHorizon_D4_04, spr_WetlandHorizon_D4_05, spr_WetlandHorizon_D4_06, spr_WetlandHorizon_D4_07, spr_WetlandHorizon_D4_08, spr_WetlandHorizon_D4_09, spr_WetlandHorizon_D4_10, spr_WetlandHorizon_D4_11, spr_WetlandHorizon_D4_12, spr_WetlandHorizon_D4_13, spr_WetlandHorizon_D4_14]],
[[spr_Wetland_M1_0_00, spr_Wetland_M1_0_01, spr_Wetland_M1_0_02, spr_Wetland_M1_0_03, spr_Wetland_M1_0_04, spr_Wetland_M1_0_05, spr_Wetland_M1_0_06, spr_Wetland_M1_0_07, spr_Wetland_M1_0_08, spr_Wetland_M1_0_09, spr_Wetland_M1_0_10, spr_Wetland_M1_0_11, spr_Wetland_M1_0_12, spr_Wetland_M1_0_13, spr_Wetland_M1_0_14],
[spr_Wetland_M1_1_00, spr_Wetland_M1_1_01, spr_Wetland_M1_1_02, spr_Wetland_M1_1_03, spr_Wetland_M1_1_04, spr_Wetland_M1_1_05, spr_Wetland_M1_1_06, spr_Wetland_M1_1_07, spr_Wetland_M1_1_08, spr_Wetland_M1_1_09, spr_Wetland_M1_1_10, spr_Wetland_M1_1_11, spr_Wetland_M1_1_12, spr_Wetland_M1_1_13, spr_Wetland_M1_1_14],
[spr_Wetland_M1_2_00, spr_Wetland_M1_2_01, spr_Wetland_M1_2_02, spr_Wetland_M1_2_03, spr_Wetland_M1_2_04, spr_Wetland_M1_2_05, spr_Wetland_M1_2_06, spr_Wetland_M1_2_07, spr_Wetland_M1_2_08, spr_Wetland_M1_2_09, spr_Wetland_M1_2_10, spr_Wetland_M1_2_11, spr_Wetland_M1_2_12, spr_Wetland_M1_2_13, spr_Wetland_M1_2_14],
[spr_WetlandHorizon_M1_00, spr_WetlandHorizon_M1_01, spr_WetlandHorizon_M1_02, spr_WetlandHorizon_M1_03, spr_WetlandHorizon_M1_04, spr_WetlandHorizon_M1_05, spr_WetlandHorizon_M1_06, spr_WetlandHorizon_M1_07, spr_WetlandHorizon_M1_08, spr_WetlandHorizon_M1_09, spr_WetlandHorizon_M1_10, spr_WetlandHorizon_M1_11, spr_WetlandHorizon_M1_12, spr_WetlandHorizon_M1_13, spr_WetlandHorizon_M1_14]],
[[spr_Wetland_M2_0_00, spr_Wetland_M2_0_01, spr_Wetland_M2_0_02, spr_Wetland_M2_0_03, spr_Wetland_M2_0_04, spr_Wetland_M2_0_05, spr_Wetland_M2_0_06, spr_Wetland_M2_0_07, spr_Wetland_M2_0_08, spr_Wetland_M2_0_09, spr_Wetland_M2_0_10, spr_Wetland_M2_0_11, spr_Wetland_M2_0_12, spr_Wetland_M2_0_13, spr_Wetland_M2_0_14],
[spr_Wetland_M2_1_00, spr_Wetland_M2_1_01, spr_Wetland_M2_1_02, spr_Wetland_M2_1_03, spr_Wetland_M2_1_04, spr_Wetland_M2_1_05, spr_Wetland_M2_1_06, spr_Wetland_M2_1_07, spr_Wetland_M2_1_08, spr_Wetland_M2_1_09, spr_Wetland_M2_1_10, spr_Wetland_M2_1_11, spr_Wetland_M2_1_12, spr_Wetland_M2_1_13, spr_Wetland_M2_1_14],
[spr_Wetland_M2_2_00, spr_Wetland_M2_2_01, spr_Wetland_M2_2_02, spr_Wetland_M2_2_03, spr_Wetland_M2_2_04, spr_Wetland_M2_2_05, spr_Wetland_M2_2_06, spr_Wetland_M2_2_07, spr_Wetland_M2_2_08, spr_Wetland_M2_2_09, spr_Wetland_M2_2_10, spr_Wetland_M2_2_11, spr_Wetland_M2_2_12, spr_Wetland_M2_2_13, spr_Wetland_M2_2_14],
[spr_WetlandHorizon_M2_00, spr_WetlandHorizon_M2_01, spr_WetlandHorizon_M2_02, spr_WetlandHorizon_M2_03, spr_WetlandHorizon_M2_04, spr_WetlandHorizon_M2_05, spr_WetlandHorizon_M2_06, spr_WetlandHorizon_M2_07, spr_WetlandHorizon_M2_08, spr_WetlandHorizon_M2_09, spr_WetlandHorizon_M2_10, spr_WetlandHorizon_M2_11, spr_WetlandHorizon_M2_12, spr_WetlandHorizon_M2_13, spr_WetlandHorizon_M2_14]],
[[spr_Wetland_M3_0_00, spr_Wetland_M3_0_01, spr_Wetland_M3_0_02, spr_Wetland_M3_0_03, spr_Wetland_M3_0_04, spr_Wetland_M3_0_05, spr_Wetland_M3_0_06, spr_Wetland_M3_0_07, spr_Wetland_M3_0_08, spr_Wetland_M3_0_09, spr_Wetland_M3_0_10, spr_Wetland_M3_0_11, spr_Wetland_M3_0_12, spr_Wetland_M3_0_13, spr_Wetland_M3_0_14],
[spr_Wetland_M3_1_00, spr_Wetland_M3_1_01, spr_Wetland_M3_1_02, spr_Wetland_M3_1_03, spr_Wetland_M3_1_04, spr_Wetland_M3_1_05, spr_Wetland_M3_1_06, spr_Wetland_M3_1_07, spr_Wetland_M3_1_08, spr_Wetland_M3_1_09, spr_Wetland_M3_1_10, spr_Wetland_M3_1_11, spr_Wetland_M3_1_12, spr_Wetland_M3_1_13, spr_Wetland_M3_1_14],
[spr_Wetland_M3_2_00, spr_Wetland_M3_2_01, spr_Wetland_M3_2_02, spr_Wetland_M3_2_03, spr_Wetland_M3_2_04, spr_Wetland_M3_2_05, spr_Wetland_M3_2_06, spr_Wetland_M3_2_07, spr_Wetland_M3_2_08, spr_Wetland_M3_2_09, spr_Wetland_M3_2_10, spr_Wetland_M3_2_11, spr_Wetland_M3_2_12, spr_Wetland_M3_2_13, spr_Wetland_M3_2_14],
[spr_WetlandHorizon_M3_00, spr_WetlandHorizon_M3_01, spr_WetlandHorizon_M3_02, spr_WetlandHorizon_M3_03, spr_WetlandHorizon_M3_04, spr_WetlandHorizon_M3_05, spr_WetlandHorizon_M3_06, spr_WetlandHorizon_M3_07, spr_WetlandHorizon_M3_08, spr_WetlandHorizon_M3_09, spr_WetlandHorizon_M3_10, spr_WetlandHorizon_M3_11, spr_WetlandHorizon_M3_12, spr_WetlandHorizon_M3_13, spr_WetlandHorizon_M3_14]],
[[spr_Wetland_M4_0_00, spr_Wetland_M4_0_01, spr_Wetland_M4_0_02, spr_Wetland_M4_0_03, spr_Wetland_M4_0_04, spr_Wetland_M4_0_05, spr_Wetland_M4_0_06, spr_Wetland_M4_0_07, spr_Wetland_M4_0_08, spr_Wetland_M4_0_09, spr_Wetland_M4_0_10, spr_Wetland_M4_0_11, spr_Wetland_M4_0_12, spr_Wetland_M4_0_13, spr_Wetland_M4_0_14],
[spr_Wetland_M4_1_00, spr_Wetland_M4_1_01, spr_Wetland_M4_1_02, spr_Wetland_M4_1_03, spr_Wetland_M4_1_04, spr_Wetland_M4_1_05, spr_Wetland_M4_1_06, spr_Wetland_M4_1_07, spr_Wetland_M4_1_08, spr_Wetland_M4_1_09, spr_Wetland_M4_1_10, spr_Wetland_M4_1_11, spr_Wetland_M4_1_12, spr_Wetland_M4_1_13, spr_Wetland_M4_1_14],
[spr_Wetland_M4_2_00, spr_Wetland_M4_2_01, spr_Wetland_M4_2_02, spr_Wetland_M4_2_03, spr_Wetland_M4_2_04, spr_Wetland_M4_2_05, spr_Wetland_M4_2_06, spr_Wetland_M4_2_07, spr_Wetland_M4_2_08, spr_Wetland_M4_2_09, spr_Wetland_M4_2_10, spr_Wetland_M4_2_11, spr_Wetland_M4_2_12, spr_Wetland_M4_2_13, spr_Wetland_M4_2_14],
[spr_WetlandHorizon_M4_00, spr_WetlandHorizon_M4_01, spr_WetlandHorizon_M4_02, spr_WetlandHorizon_M4_03, spr_WetlandHorizon_M4_04, spr_WetlandHorizon_M4_05, spr_WetlandHorizon_M4_06, spr_WetlandHorizon_M4_07, spr_WetlandHorizon_M4_08, spr_WetlandHorizon_M4_09, spr_WetlandHorizon_M4_10, spr_WetlandHorizon_M4_11, spr_WetlandHorizon_M4_12, spr_WetlandHorizon_M4_13, spr_WetlandHorizon_M4_14]],
[[spr_Wetland_N1_0_00, spr_Wetland_N1_0_01, spr_Wetland_N1_0_02, spr_Wetland_N1_0_03, spr_Wetland_N1_0_04, spr_Wetland_N1_0_05, spr_Wetland_N1_0_06, spr_Wetland_N1_0_07, spr_Wetland_N1_0_08, spr_Wetland_N1_0_09, spr_Wetland_N1_0_10, spr_Wetland_N1_0_11, spr_Wetland_N1_0_12, spr_Wetland_N1_0_13, spr_Wetland_N1_0_14],
[spr_Wetland_N1_1_00, spr_Wetland_N1_1_01, spr_Wetland_N1_1_02, spr_Wetland_N1_1_03, spr_Wetland_N1_1_04, spr_Wetland_N1_1_05, spr_Wetland_N1_1_06, spr_Wetland_N1_1_07, spr_Wetland_N1_1_08, spr_Wetland_N1_1_09, spr_Wetland_N1_1_10, spr_Wetland_N1_1_11, spr_Wetland_N1_1_12, spr_Wetland_N1_1_13, spr_Wetland_N1_1_14],
[spr_Wetland_N1_2_00, spr_Wetland_N1_2_01, spr_Wetland_N1_2_02, spr_Wetland_N1_2_03, spr_Wetland_N1_2_04, spr_Wetland_N1_2_05, spr_Wetland_N1_2_06, spr_Wetland_N1_2_07, spr_Wetland_N1_2_08, spr_Wetland_N1_2_09, spr_Wetland_N1_2_10, spr_Wetland_N1_2_11, spr_Wetland_N1_2_12, spr_Wetland_N1_2_13, spr_Wetland_N1_2_14],
[spr_WetlandHorizon_N1_00, spr_WetlandHorizon_N1_01, spr_WetlandHorizon_N1_02, spr_WetlandHorizon_N1_03, spr_WetlandHorizon_N1_04, spr_WetlandHorizon_N1_05, spr_WetlandHorizon_N1_06, spr_WetlandHorizon_N1_07, spr_WetlandHorizon_N1_08, spr_WetlandHorizon_N1_09, spr_WetlandHorizon_N1_10, spr_WetlandHorizon_N1_11, spr_WetlandHorizon_N1_12, spr_WetlandHorizon_N1_13, spr_WetlandHorizon_N1_14]],
[[spr_Wetland_N2_0_00, spr_Wetland_N2_0_01, spr_Wetland_N2_0_02, spr_Wetland_N2_0_03, spr_Wetland_N2_0_04, spr_Wetland_N2_0_05, spr_Wetland_N2_0_06, spr_Wetland_N2_0_07, spr_Wetland_N2_0_08, spr_Wetland_N2_0_09, spr_Wetland_N2_0_10, spr_Wetland_N2_0_11, spr_Wetland_N2_0_12, spr_Wetland_N2_0_13, spr_Wetland_N2_0_14],
[spr_Wetland_N2_1_00, spr_Wetland_N2_1_01, spr_Wetland_N2_1_02, spr_Wetland_N2_1_03, spr_Wetland_N2_1_04, spr_Wetland_N2_1_05, spr_Wetland_N2_1_06, spr_Wetland_N2_1_07, spr_Wetland_N2_1_08, spr_Wetland_N2_1_09, spr_Wetland_N2_1_10, spr_Wetland_N2_1_11, spr_Wetland_N2_1_12, spr_Wetland_N2_1_13, spr_Wetland_N2_1_14],
[spr_Wetland_N2_2_00, spr_Wetland_N2_2_01, spr_Wetland_N2_2_02, spr_Wetland_N2_2_03, spr_Wetland_N2_2_04, spr_Wetland_N2_2_05, spr_Wetland_N2_2_06, spr_Wetland_N2_2_07, spr_Wetland_N2_2_08, spr_Wetland_N2_2_09, spr_Wetland_N2_2_10, spr_Wetland_N2_2_11, spr_Wetland_N2_2_12, spr_Wetland_N2_2_13, spr_Wetland_N2_2_14],
[spr_WetlandHorizon_N2_00, spr_WetlandHorizon_N2_01, spr_WetlandHorizon_N2_02, spr_WetlandHorizon_N2_03, spr_WetlandHorizon_N2_04, spr_WetlandHorizon_N2_05, spr_WetlandHorizon_N2_06, spr_WetlandHorizon_N2_07, spr_WetlandHorizon_N2_08, spr_WetlandHorizon_N2_09, spr_WetlandHorizon_N2_10, spr_WetlandHorizon_N2_11, spr_WetlandHorizon_N2_12, spr_WetlandHorizon_N2_13, spr_WetlandHorizon_N2_14]],
[[spr_Wetland_N3_0_00, spr_Wetland_N3_0_01, spr_Wetland_N3_0_02, spr_Wetland_N3_0_03, spr_Wetland_N3_0_04, spr_Wetland_N3_0_05, spr_Wetland_N3_0_06, spr_Wetland_N3_0_07, spr_Wetland_N3_0_08, spr_Wetland_N3_0_09, spr_Wetland_N3_0_10, spr_Wetland_N3_0_11, spr_Wetland_N3_0_12, spr_Wetland_N3_0_13, spr_Wetland_N3_0_14],
[spr_Wetland_N3_1_00, spr_Wetland_N3_1_01, spr_Wetland_N3_1_02, spr_Wetland_N3_1_03, spr_Wetland_N3_1_04, spr_Wetland_N3_1_05, spr_Wetland_N3_1_06, spr_Wetland_N3_1_07, spr_Wetland_N3_1_08, spr_Wetland_N3_1_09, spr_Wetland_N3_1_10, spr_Wetland_N3_1_11, spr_Wetland_N3_1_12, spr_Wetland_N3_1_13, spr_Wetland_N3_1_14],
[spr_Wetland_N3_2_00, spr_Wetland_N3_2_01, spr_Wetland_N3_2_02, spr_Wetland_N3_2_03, spr_Wetland_N3_2_04, spr_Wetland_N3_2_05, spr_Wetland_N3_2_06, spr_Wetland_N3_2_07, spr_Wetland_N3_2_08, spr_Wetland_N3_2_09, spr_Wetland_N3_2_10, spr_Wetland_N3_2_11, spr_Wetland_N3_2_12, spr_Wetland_N3_2_13, spr_Wetland_N3_2_14],
[spr_WetlandHorizon_N3_00, spr_WetlandHorizon_N3_01, spr_WetlandHorizon_N3_02, spr_WetlandHorizon_N3_03, spr_WetlandHorizon_N3_04, spr_WetlandHorizon_N3_05, spr_WetlandHorizon_N3_06, spr_WetlandHorizon_N3_07, spr_WetlandHorizon_N3_08, spr_WetlandHorizon_N3_09, spr_WetlandHorizon_N3_10, spr_WetlandHorizon_N3_11, spr_WetlandHorizon_N3_12, spr_WetlandHorizon_N3_13, spr_WetlandHorizon_N3_14]],
[[spr_Wetland_N4_0_00, spr_Wetland_N4_0_01, spr_Wetland_N4_0_02, spr_Wetland_N4_0_03, spr_Wetland_N4_0_04, spr_Wetland_N4_0_05, spr_Wetland_N4_0_06, spr_Wetland_N4_0_07, spr_Wetland_N4_0_08, spr_Wetland_N4_0_09, spr_Wetland_N4_0_10, spr_Wetland_N4_0_11, spr_Wetland_N4_0_12, spr_Wetland_N4_0_13, spr_Wetland_N4_0_14],
[spr_Wetland_N4_1_00, spr_Wetland_N4_1_01, spr_Wetland_N4_1_02, spr_Wetland_N4_1_03, spr_Wetland_N4_1_04, spr_Wetland_N4_1_05, spr_Wetland_N4_1_06, spr_Wetland_N4_1_07, spr_Wetland_N4_1_08, spr_Wetland_N4_1_09, spr_Wetland_N4_1_10, spr_Wetland_N4_1_11, spr_Wetland_N4_1_12, spr_Wetland_N4_1_13, spr_Wetland_N4_1_14],
[spr_Wetland_N4_2_00, spr_Wetland_N4_2_01, spr_Wetland_N4_2_02, spr_Wetland_N4_2_03, spr_Wetland_N4_2_04, spr_Wetland_N4_2_05, spr_Wetland_N4_2_06, spr_Wetland_N4_2_07, spr_Wetland_N4_2_08, spr_Wetland_N4_2_09, spr_Wetland_N4_2_10, spr_Wetland_N4_2_11, spr_Wetland_N4_2_12, spr_Wetland_N4_2_13, spr_Wetland_N4_2_14],
[spr_WetlandHorizon_N4_00, spr_WetlandHorizon_N4_01, spr_WetlandHorizon_N4_02, spr_WetlandHorizon_N4_03, spr_WetlandHorizon_N4_04, spr_WetlandHorizon_N4_05, spr_WetlandHorizon_N4_06, spr_WetlandHorizon_N4_07, spr_WetlandHorizon_N4_08, spr_WetlandHorizon_N4_09, spr_WetlandHorizon_N4_10, spr_WetlandHorizon_N4_11, spr_WetlandHorizon_N4_12, spr_WetlandHorizon_N4_13, spr_WetlandHorizon_N4_14]]];
    return _rows;
}
function WetlandMasks() {
    static _rows = [[[spr_WetlandWind_1_0_00, spr_WetlandWind_1_0_01, spr_WetlandWind_1_0_02, spr_WetlandWind_1_0_03, spr_WetlandWind_1_0_04, spr_WetlandWind_1_0_05, spr_WetlandWind_1_0_06, spr_WetlandWind_1_0_07, spr_WetlandWind_1_0_08, spr_WetlandWind_1_0_09, spr_WetlandWind_1_0_10, spr_WetlandWind_1_0_11, spr_WetlandWind_1_0_12, spr_WetlandWind_1_0_13, spr_WetlandWind_1_0_14],
[spr_WetlandWind_1_1_00, spr_WetlandWind_1_1_01, spr_WetlandWind_1_1_02, spr_WetlandWind_1_1_03, spr_WetlandWind_1_1_04, spr_WetlandWind_1_1_05, spr_WetlandWind_1_1_06, spr_WetlandWind_1_1_07, spr_WetlandWind_1_1_08, spr_WetlandWind_1_1_09, spr_WetlandWind_1_1_10, spr_WetlandWind_1_1_11, spr_WetlandWind_1_1_12, spr_WetlandWind_1_1_13, spr_WetlandWind_1_1_14],
[spr_WetlandWind_1_2_00, spr_WetlandWind_1_2_01, spr_WetlandWind_1_2_02, spr_WetlandWind_1_2_03, spr_WetlandWind_1_2_04, spr_WetlandWind_1_2_05, spr_WetlandWind_1_2_06, spr_WetlandWind_1_2_07, spr_WetlandWind_1_2_08, spr_WetlandWind_1_2_09, spr_WetlandWind_1_2_10, spr_WetlandWind_1_2_11, spr_WetlandWind_1_2_12, spr_WetlandWind_1_2_13, spr_WetlandWind_1_2_14]],
[[spr_WetlandWind_2_0_00, spr_WetlandWind_2_0_01, spr_WetlandWind_2_0_02, spr_WetlandWind_2_0_03, spr_WetlandWind_2_0_04, spr_WetlandWind_2_0_05, spr_WetlandWind_2_0_06, spr_WetlandWind_2_0_07, spr_WetlandWind_2_0_08, spr_WetlandWind_2_0_09, spr_WetlandWind_2_0_10, spr_WetlandWind_2_0_11, spr_WetlandWind_2_0_12, spr_WetlandWind_2_0_13, spr_WetlandWind_2_0_14],
[spr_WetlandWind_2_1_00, spr_WetlandWind_2_1_01, spr_WetlandWind_2_1_02, spr_WetlandWind_2_1_03, spr_WetlandWind_2_1_04, spr_WetlandWind_2_1_05, spr_WetlandWind_2_1_06, spr_WetlandWind_2_1_07, spr_WetlandWind_2_1_08, spr_WetlandWind_2_1_09, spr_WetlandWind_2_1_10, spr_WetlandWind_2_1_11, spr_WetlandWind_2_1_12, spr_WetlandWind_2_1_13, spr_WetlandWind_2_1_14],
[spr_WetlandWind_2_2_00, spr_WetlandWind_2_2_01, spr_WetlandWind_2_2_02, spr_WetlandWind_2_2_03, spr_WetlandWind_2_2_04, spr_WetlandWind_2_2_05, spr_WetlandWind_2_2_06, spr_WetlandWind_2_2_07, spr_WetlandWind_2_2_08, spr_WetlandWind_2_2_09, spr_WetlandWind_2_2_10, spr_WetlandWind_2_2_11, spr_WetlandWind_2_2_12, spr_WetlandWind_2_2_13, spr_WetlandWind_2_2_14]],
[[spr_WetlandWind_3_0_00, spr_WetlandWind_3_0_01, spr_WetlandWind_3_0_02, spr_WetlandWind_3_0_03, spr_WetlandWind_3_0_04, spr_WetlandWind_3_0_05, spr_WetlandWind_3_0_06, spr_WetlandWind_3_0_07, spr_WetlandWind_3_0_08, spr_WetlandWind_3_0_09, spr_WetlandWind_3_0_10, spr_WetlandWind_3_0_11, spr_WetlandWind_3_0_12, spr_WetlandWind_3_0_13, spr_WetlandWind_3_0_14],
[spr_WetlandWind_3_1_00, spr_WetlandWind_3_1_01, spr_WetlandWind_3_1_02, spr_WetlandWind_3_1_03, spr_WetlandWind_3_1_04, spr_WetlandWind_3_1_05, spr_WetlandWind_3_1_06, spr_WetlandWind_3_1_07, spr_WetlandWind_3_1_08, spr_WetlandWind_3_1_09, spr_WetlandWind_3_1_10, spr_WetlandWind_3_1_11, spr_WetlandWind_3_1_12, spr_WetlandWind_3_1_13, spr_WetlandWind_3_1_14],
[spr_WetlandWind_3_2_00, spr_WetlandWind_3_2_01, spr_WetlandWind_3_2_02, spr_WetlandWind_3_2_03, spr_WetlandWind_3_2_04, spr_WetlandWind_3_2_05, spr_WetlandWind_3_2_06, spr_WetlandWind_3_2_07, spr_WetlandWind_3_2_08, spr_WetlandWind_3_2_09, spr_WetlandWind_3_2_10, spr_WetlandWind_3_2_11, spr_WetlandWind_3_2_12, spr_WetlandWind_3_2_13, spr_WetlandWind_3_2_14]],
[]];
    return _rows;
}
