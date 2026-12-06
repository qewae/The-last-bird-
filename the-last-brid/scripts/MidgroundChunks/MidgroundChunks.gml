/// Native-resolution midground sections. Original panorama IDs remain the state selectors.
function MidgroundChunksLayout(_sprite)
{
    static _layouts = [
        { width: 15000, height: 1500, ox: 0, oy: 0, core: 1000, group: "MidChunks_D1", strips: [spr_MidStrip_D1_00, spr_MidStrip_D1_01, spr_MidStrip_D1_02, spr_MidStrip_D1_03, spr_MidStrip_D1_04, spr_MidStrip_D1_05, spr_MidStrip_D1_06, spr_MidStrip_D1_07, spr_MidStrip_D1_08, spr_MidStrip_D1_09, spr_MidStrip_D1_10, spr_MidStrip_D1_11, spr_MidStrip_D1_12, spr_MidStrip_D1_13, spr_MidStrip_D1_14] },
        { width: 15000, height: 1500, ox: 0, oy: 0, core: 1000, group: "MidChunks_D2", strips: [spr_MidStrip_D2_00, spr_MidStrip_D2_01, spr_MidStrip_D2_02, spr_MidStrip_D2_03, spr_MidStrip_D2_04, spr_MidStrip_D2_05, spr_MidStrip_D2_06, spr_MidStrip_D2_07, spr_MidStrip_D2_08, spr_MidStrip_D2_09, spr_MidStrip_D2_10, spr_MidStrip_D2_11, spr_MidStrip_D2_12, spr_MidStrip_D2_13, spr_MidStrip_D2_14] },
        { width: 15000, height: 1500, ox: 0, oy: 0, core: 1000, group: "MidChunks_D3", strips: [spr_MidStrip_D3_00, spr_MidStrip_D3_01, spr_MidStrip_D3_02, spr_MidStrip_D3_03, spr_MidStrip_D3_04, spr_MidStrip_D3_05, spr_MidStrip_D3_06, spr_MidStrip_D3_07, spr_MidStrip_D3_08, spr_MidStrip_D3_09, spr_MidStrip_D3_10, spr_MidStrip_D3_11, spr_MidStrip_D3_12, spr_MidStrip_D3_13, spr_MidStrip_D3_14] },
        { width: 15000, height: 1500, ox: 0, oy: 0, core: 1000, group: "MidChunks_D4", strips: [spr_MidStrip_D4_00, spr_MidStrip_D4_01, spr_MidStrip_D4_02, spr_MidStrip_D4_03, spr_MidStrip_D4_04, spr_MidStrip_D4_05, spr_MidStrip_D4_06, spr_MidStrip_D4_07, spr_MidStrip_D4_08, spr_MidStrip_D4_09, spr_MidStrip_D4_10, spr_MidStrip_D4_11, spr_MidStrip_D4_12, spr_MidStrip_D4_13, spr_MidStrip_D4_14] },
        { width: 15000, height: 1500, ox: 0, oy: 0, core: 1000, group: "MidChunks_M1", strips: [spr_MidStrip_M1_00, spr_MidStrip_M1_01, spr_MidStrip_M1_02, spr_MidStrip_M1_03, spr_MidStrip_M1_04, spr_MidStrip_M1_05, spr_MidStrip_M1_06, spr_MidStrip_M1_07, spr_MidStrip_M1_08, spr_MidStrip_M1_09, spr_MidStrip_M1_10, spr_MidStrip_M1_11, spr_MidStrip_M1_12, spr_MidStrip_M1_13, spr_MidStrip_M1_14] },
        { width: 15000, height: 1500, ox: 0, oy: 0, core: 1000, group: "MidChunks_M2", strips: [spr_MidStrip_M2_00, spr_MidStrip_M2_01, spr_MidStrip_M2_02, spr_MidStrip_M2_03, spr_MidStrip_M2_04, spr_MidStrip_M2_05, spr_MidStrip_M2_06, spr_MidStrip_M2_07, spr_MidStrip_M2_08, spr_MidStrip_M2_09, spr_MidStrip_M2_10, spr_MidStrip_M2_11, spr_MidStrip_M2_12, spr_MidStrip_M2_13, spr_MidStrip_M2_14] },
        { width: 15000, height: 1500, ox: 0, oy: 0, core: 1000, group: "MidChunks_M3", strips: [spr_MidStrip_M3_00, spr_MidStrip_M3_01, spr_MidStrip_M3_02, spr_MidStrip_M3_03, spr_MidStrip_M3_04, spr_MidStrip_M3_05, spr_MidStrip_M3_06, spr_MidStrip_M3_07, spr_MidStrip_M3_08, spr_MidStrip_M3_09, spr_MidStrip_M3_10, spr_MidStrip_M3_11, spr_MidStrip_M3_12, spr_MidStrip_M3_13, spr_MidStrip_M3_14] },
        { width: 15000, height: 1500, ox: 0, oy: 0, core: 1000, group: "MidChunks_M4", strips: [spr_MidStrip_M4_00, spr_MidStrip_M4_01, spr_MidStrip_M4_02, spr_MidStrip_M4_03, spr_MidStrip_M4_04, spr_MidStrip_M4_05, spr_MidStrip_M4_06, spr_MidStrip_M4_07, spr_MidStrip_M4_08, spr_MidStrip_M4_09, spr_MidStrip_M4_10, spr_MidStrip_M4_11, spr_MidStrip_M4_12, spr_MidStrip_M4_13, spr_MidStrip_M4_14] },
        { width: 15000, height: 1500, ox: 0, oy: 0, core: 1000, group: "MidChunks_N1", strips: [spr_MidStrip_N1_00, spr_MidStrip_N1_01, spr_MidStrip_N1_02, spr_MidStrip_N1_03, spr_MidStrip_N1_04, spr_MidStrip_N1_05, spr_MidStrip_N1_06, spr_MidStrip_N1_07, spr_MidStrip_N1_08, spr_MidStrip_N1_09, spr_MidStrip_N1_10, spr_MidStrip_N1_11, spr_MidStrip_N1_12, spr_MidStrip_N1_13, spr_MidStrip_N1_14] },
        { width: 15000, height: 1500, ox: 0, oy: 0, core: 1000, group: "MidChunks_N2", strips: [spr_MidStrip_N2_00, spr_MidStrip_N2_01, spr_MidStrip_N2_02, spr_MidStrip_N2_03, spr_MidStrip_N2_04, spr_MidStrip_N2_05, spr_MidStrip_N2_06, spr_MidStrip_N2_07, spr_MidStrip_N2_08, spr_MidStrip_N2_09, spr_MidStrip_N2_10, spr_MidStrip_N2_11, spr_MidStrip_N2_12, spr_MidStrip_N2_13, spr_MidStrip_N2_14] },
        { width: 15000, height: 1500, ox: 0, oy: 0, core: 1000, group: "MidChunks_N3", strips: [spr_MidStrip_N3_00, spr_MidStrip_N3_01, spr_MidStrip_N3_02, spr_MidStrip_N3_03, spr_MidStrip_N3_04, spr_MidStrip_N3_05, spr_MidStrip_N3_06, spr_MidStrip_N3_07, spr_MidStrip_N3_08, spr_MidStrip_N3_09, spr_MidStrip_N3_10, spr_MidStrip_N3_11, spr_MidStrip_N3_12, spr_MidStrip_N3_13, spr_MidStrip_N3_14] },
        { width: 15000, height: 1500, ox: 0, oy: 0, core: 1000, group: "MidChunks_N4", strips: [spr_MidStrip_N4_00, spr_MidStrip_N4_01, spr_MidStrip_N4_02, spr_MidStrip_N4_03, spr_MidStrip_N4_04, spr_MidStrip_N4_05, spr_MidStrip_N4_06, spr_MidStrip_N4_07, spr_MidStrip_N4_08, spr_MidStrip_N4_09, spr_MidStrip_N4_10, spr_MidStrip_N4_11, spr_MidStrip_N4_12, spr_MidStrip_N4_13, spr_MidStrip_N4_14] }
    ];
    switch (_sprite)
    {
        case spr_MidD1:
        case spr_ForestMid:
            return _layouts[0];
        case spr_MidD2:
            return _layouts[1];
        case spr_MidD3:
            return _layouts[2];
        case spr_MidD4:
            return _layouts[3];
        case spr_MidM1:
            return _layouts[4];
        case spr_MidM2:
            return _layouts[5];
        case spr_MidM3:
            return _layouts[6];
        case spr_MidM4:
            return _layouts[7];
        case spr_MidN1:
            return _layouts[8];
        case spr_MidN2:
            return _layouts[9];
        case spr_MidN3:
            return _layouts[10];
        case spr_MidN4:
            return _layouts[11];
        default: return undefined;
    }
}

function MidgroundChunksAddGroup(_groups, _group)
{
    for (var _i = 0; _i < array_length(_groups); _i++)
        if (_groups[_i] == _group) return _groups;
    array_push(_groups, _group);
    return _groups;
}

function MidgroundChunksRetainGroups(_needed)
{
    if (!variable_global_exists("midground_chunk_groups"))
        global.midground_chunk_groups = [];
    var _previous = global.midground_chunk_groups;
    for (var _i = 0; _i < array_length(_previous); _i++)
    {
        var _keep = false;
        for (var _j = 0; _j < array_length(_needed); _j++)
            if (_previous[_i] == _needed[_j]) _keep = true;
        if (!_keep)
        {
            // Per-page flush works with the project's existing 2024 runtime.
            var _textures = texturegroup_get_textures(_previous[_i]);
            for (var _t = 0; _t < array_length(_textures); _t++)
                texture_flush(_textures[_t]);
        }
    }
    global.midground_chunk_groups = _needed;
}

function MidgroundChunksRestoreBackground()
{
    if (!mid_chunk_suppressed) return;
    var _layer = layer_get_id("Background_Mid");
    if (_layer == mid_chunk_layer && _layer != -1)
    {
        if (layer_background_get_id(_layer) == mid_chunk_background)
            layer_background_visible(mid_chunk_background, mid_chunk_was_visible);
    }
    mid_chunk_suppressed = false;
}

function MidgroundChunksRoomStart()
{
    if (id != instance_find(obj_BackGroundMovement, 0)) return;
    MidgroundChunksRestoreBackground();
    mid_chunk_layer = -1;
    mid_chunk_background = -1;
    if (room != Forest) return;
    mid_chunk_layer = layer_get_id("Background_Mid");
    if (mid_chunk_layer == -1) return;
    mid_chunk_background = layer_background_get_id(mid_chunk_layer);
    if (mid_chunk_background == -1) return;
    // Install once at Room Start, at the background's original depth.
    layer_script_begin(mid_chunk_layer, MidgroundChunksLayerDraw);
}

function MidgroundChunksPrepare()
{
    if (room != Forest || id != instance_find(obj_BackGroundMovement, 0)) return;
    if (ForestWindActive()) WetlandPrepare();
    var _needed = [];
    var _layer = layer_get_id("Background_Mid");
    if (_layer == mid_chunk_layer && _layer != -1)
    {
        var _background = layer_background_get_id(_layer);
        if (_background == mid_chunk_background && _background != -1)
        {
            mid_chunk_was_visible = layer_background_get_visible(_background);
            var _layout = MidgroundChunksLayout(layer_background_get_sprite(_background));
            if (!is_undefined(_layout) && mid_chunk_was_visible && layer_get_visible(_layer))
            {
                layer_background_visible(_background, false);
                mid_chunk_suppressed = true;
                _needed = MidgroundChunksAddGroup(_needed, _layout.group);
            }
        }
    }
    with (obj_forest)
    {
        var _layout = MidgroundChunksLayout(sprite_index);
        if (visible && !is_undefined(_layout))
            _needed = MidgroundChunksAddGroup(_needed, _layout.group);
    }
    if (ForestWindActive())
    {
        _needed = MidgroundChunksAddGroup(_needed, "ForestWind_Day1");
        var _phase = ForestWindPhase();
        var _stage = ForestWindStage(layer_background_get_sprite(mid_chunk_background));
        _needed = MidgroundChunksAddGroup(_needed, ForestWindLayout(false, _phase, _stage).group);
        _needed = MidgroundChunksAddGroup(_needed, ForestWindLayout(true, _phase, 1).group);
        _needed = MidgroundChunksAddGroup(_needed, "ForestRowsData");
        _needed = MidgroundChunksAddGroup(_needed, ForestRowsLayout(_stage).group);
    }
    MidgroundChunksRetainGroups(_needed);
}

function MidgroundChunksView()
{
    var _camera = camera_get_active();
    if (_camera != -1)
        return [camera_get_view_x(_camera), camera_get_view_y(_camera),
                camera_get_view_width(_camera), camera_get_view_height(_camera)];
    return [0, 0, room_width, room_height];
}

function MidgroundChunksDrawSprite(_sprite, _frame, _x, _y, _sx, _sy, _angle, _blend, _alpha, _filtered, _view_bounds = undefined)
{
    var _layout = MidgroundChunksLayout(_sprite);
    if (is_undefined(_layout)) return false;
    var _view = is_undefined(_view_bounds) ? MidgroundChunksView() : _view_bounds;
    var _filter = gpu_get_texfilter();
    gpu_set_texfilter(_filtered);
    var _cos = dcos(_angle);
    var _sin = dsin(_angle);
    var _cursor = 0;
    for (var _i = 0; _i < array_length(_layout.strips); _i++)
    {
        var _strip = _layout.strips[_i];
        var _width = min(_layout.core, _layout.width - _cursor);
        var _dx = (_cursor - _layout.ox) * _sx;
        var _dy = -_layout.oy * _sy;
        var _draw_x = _x + _dx * _cos + _dy * _sin;
        var _draw_y = _y - _dx * _sin + _dy * _cos;
        var _show = true;
        if (_angle == 0 && _sx > 0 && _sy > 0)
            _show = _draw_x + _width * _sx > _view[0] - 1
                && _draw_x < _view[0] + _view[2] + 1
                && _draw_y + _layout.height * _sy > _view[1] - 1
                && _draw_y < _view[1] + _view[3] + 1;
        if (_show)
            draw_sprite_general(_strip, _frame, 1, 0, _width, _layout.height,
                _draw_x, _draw_y, _sx, _sy, _angle,
                _blend, _blend, _blend, _blend, _alpha);
        _cursor += _width;
    }
    gpu_set_texfilter(_filter);
    return true;
}

function MidgroundChunksDrawBackground(_layer, _background)
{
    var _sprite = layer_background_get_sprite(_background);
    var _layout = MidgroundChunksLayout(_sprite);
    if (is_undefined(_layout)) return;
    var _sx = layer_background_get_xscale(_background);
    var _sy = layer_background_get_yscale(_background);
    if (layer_background_get_stretch(_background))
    {
        _sx = room_width / _layout.width;
        _sy = room_height / _layout.height;
    }
    var _base_x = layer_get_x(_layer);
    var _base_y = layer_get_y(_layer);
    var _view = MidgroundChunksView();
    var _repeat_x = layer_background_get_htiled(_background);
    var _repeat_y = layer_background_get_vtiled(_background);
    var _period_x = abs(_layout.width * _sx);
    var _period_y = abs(_layout.height * _sy);
    if (_period_x <= 0 || _period_y <= 0) return;
    var _first_x = _repeat_x ? floor((_view[0] - _base_x) / _period_x) : 0;
    var _last_x = _repeat_x ? floor((_view[0] + _view[2] - _base_x) / _period_x) : 0;
    var _first_y = _repeat_y ? floor((_view[1] - _base_y) / _period_y) : 0;
    var _last_y = _repeat_y ? floor((_view[1] + _view[3] - _base_y) / _period_y) : 0;
    for (var _ty = _first_y; _ty <= _last_y; _ty++)
        for (var _tx = _first_x; _tx <= _last_x; _tx++)
            MidgroundChunksDrawSprite(_sprite, layer_background_get_index(_background),
                _base_x + _tx * _period_x, _base_y + _ty * _period_y,
                _sx, _sy, 0, layer_background_get_blend(_background),
                layer_background_get_alpha(_background), false);
}

function MidgroundChunksLayerDraw()
{
    if (room != Forest || event_type != ev_draw || event_number != ev_draw_normal) return;
    var _owner = instance_find(obj_BackGroundMovement, 0);
    if (!instance_exists(_owner)) return;
    with (_owner)
    {
        if (mid_chunk_suppressed && layer_get_visible(mid_chunk_layer))
            MidgroundChunksDrawBackground(mid_chunk_layer, mid_chunk_background);
    }
}
