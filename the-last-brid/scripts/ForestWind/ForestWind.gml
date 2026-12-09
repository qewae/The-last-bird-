function ForestWindPhase()
{
    return global.time <= 2 ? 0 : (global.time <= 4 ? 1 : 2);
}

function ForestWindStage(_sprite)
{
    switch (_sprite)
    {
        case spr_MidD2: case spr_MidM2: case spr_MidN2: return 2;
        case spr_MidD3: case spr_MidM3: case spr_MidN3: return 3;
        case spr_MidD4: case spr_MidM4: case spr_MidN4: return 4;
        default: return 1;
    }
}

function ForestWindLayout(_distant, _phase, _stage)
{
    static _distantD = {group:"ForestWind_Day1", strips:[spr_Wind_distant_00, spr_Wind_distant_01, spr_Wind_distant_02, spr_Wind_distant_03, spr_Wind_distant_04, spr_Wind_distant_05, spr_Wind_distant_06, spr_Wind_distant_07, spr_Wind_distant_08, spr_Wind_distant_09, spr_Wind_distant_10, spr_Wind_distant_11, spr_Wind_distant_12, spr_Wind_distant_13, spr_Wind_distant_14]};
    static _distantM = {group:"ForestNew_distant_M", strips:[spr_ForestNew_distant_M_00, spr_ForestNew_distant_M_01, spr_ForestNew_distant_M_02, spr_ForestNew_distant_M_03, spr_ForestNew_distant_M_04, spr_ForestNew_distant_M_05, spr_ForestNew_distant_M_06, spr_ForestNew_distant_M_07, spr_ForestNew_distant_M_08, spr_ForestNew_distant_M_09, spr_ForestNew_distant_M_10, spr_ForestNew_distant_M_11, spr_ForestNew_distant_M_12, spr_ForestNew_distant_M_13, spr_ForestNew_distant_M_14]};
    static _distantN = {group:"ForestNew_distant_N", strips:[spr_ForestNew_distant_N_00, spr_ForestNew_distant_N_01, spr_ForestNew_distant_N_02, spr_ForestNew_distant_N_03, spr_ForestNew_distant_N_04, spr_ForestNew_distant_N_05, spr_ForestNew_distant_N_06, spr_ForestNew_distant_N_07, spr_ForestNew_distant_N_08, spr_ForestNew_distant_N_09, spr_ForestNew_distant_N_10, spr_ForestNew_distant_N_11, spr_ForestNew_distant_N_12, spr_ForestNew_distant_N_13, spr_ForestNew_distant_N_14]};
    static _nearD1 = {group:"ForestWind_Day1", strips:[spr_Wind_near_00, spr_Wind_near_01, spr_Wind_near_02, spr_Wind_near_03, spr_Wind_near_04, spr_Wind_near_05, spr_Wind_near_06, spr_Wind_near_07, spr_Wind_near_08, spr_Wind_near_09, spr_Wind_near_10, spr_Wind_near_11, spr_Wind_near_12, spr_Wind_near_13, spr_Wind_near_14]};
    static _nearD2 = {group:"ForestNew_near_D2", strips:[spr_ForestNew_near_D2_00, spr_ForestNew_near_D2_01, spr_ForestNew_near_D2_02, spr_ForestNew_near_D2_03, spr_ForestNew_near_D2_04, spr_ForestNew_near_D2_05, spr_ForestNew_near_D2_06, spr_ForestNew_near_D2_07, spr_ForestNew_near_D2_08, spr_ForestNew_near_D2_09, spr_ForestNew_near_D2_10, spr_ForestNew_near_D2_11, spr_ForestNew_near_D2_12, spr_ForestNew_near_D2_13, spr_ForestNew_near_D2_14]};
    static _nearD3 = {group:"ForestNew_near_D3", strips:[spr_ForestNew_near_D3_00, spr_ForestNew_near_D3_01, spr_ForestNew_near_D3_02, spr_ForestNew_near_D3_03, spr_ForestNew_near_D3_04, spr_ForestNew_near_D3_05, spr_ForestNew_near_D3_06, spr_ForestNew_near_D3_07, spr_ForestNew_near_D3_08, spr_ForestNew_near_D3_09, spr_ForestNew_near_D3_10, spr_ForestNew_near_D3_11, spr_ForestNew_near_D3_12, spr_ForestNew_near_D3_13, spr_ForestNew_near_D3_14]};
    static _nearD4 = {group:"ForestNew_near_D4", strips:[spr_ForestNew_near_D4_00, spr_ForestNew_near_D4_01, spr_ForestNew_near_D4_02, spr_ForestNew_near_D4_03, spr_ForestNew_near_D4_04, spr_ForestNew_near_D4_05, spr_ForestNew_near_D4_06, spr_ForestNew_near_D4_07, spr_ForestNew_near_D4_08, spr_ForestNew_near_D4_09, spr_ForestNew_near_D4_10, spr_ForestNew_near_D4_11, spr_ForestNew_near_D4_12, spr_ForestNew_near_D4_13, spr_ForestNew_near_D4_14]};
    static _nearM1 = {group:"ForestNew_near_M1", strips:[spr_ForestNew_near_M1_00, spr_ForestNew_near_M1_01, spr_ForestNew_near_M1_02, spr_ForestNew_near_M1_03, spr_ForestNew_near_M1_04, spr_ForestNew_near_M1_05, spr_ForestNew_near_M1_06, spr_ForestNew_near_M1_07, spr_ForestNew_near_M1_08, spr_ForestNew_near_M1_09, spr_ForestNew_near_M1_10, spr_ForestNew_near_M1_11, spr_ForestNew_near_M1_12, spr_ForestNew_near_M1_13, spr_ForestNew_near_M1_14]};
    static _nearM2 = {group:"ForestNew_near_M2", strips:[spr_ForestNew_near_M2_00, spr_ForestNew_near_M2_01, spr_ForestNew_near_M2_02, spr_ForestNew_near_M2_03, spr_ForestNew_near_M2_04, spr_ForestNew_near_M2_05, spr_ForestNew_near_M2_06, spr_ForestNew_near_M2_07, spr_ForestNew_near_M2_08, spr_ForestNew_near_M2_09, spr_ForestNew_near_M2_10, spr_ForestNew_near_M2_11, spr_ForestNew_near_M2_12, spr_ForestNew_near_M2_13, spr_ForestNew_near_M2_14]};
    static _nearM3 = {group:"ForestNew_near_M3", strips:[spr_ForestNew_near_M3_00, spr_ForestNew_near_M3_01, spr_ForestNew_near_M3_02, spr_ForestNew_near_M3_03, spr_ForestNew_near_M3_04, spr_ForestNew_near_M3_05, spr_ForestNew_near_M3_06, spr_ForestNew_near_M3_07, spr_ForestNew_near_M3_08, spr_ForestNew_near_M3_09, spr_ForestNew_near_M3_10, spr_ForestNew_near_M3_11, spr_ForestNew_near_M3_12, spr_ForestNew_near_M3_13, spr_ForestNew_near_M3_14]};
    static _nearM4 = {group:"ForestNew_near_M4", strips:[spr_ForestNew_near_M4_00, spr_ForestNew_near_M4_01, spr_ForestNew_near_M4_02, spr_ForestNew_near_M4_03, spr_ForestNew_near_M4_04, spr_ForestNew_near_M4_05, spr_ForestNew_near_M4_06, spr_ForestNew_near_M4_07, spr_ForestNew_near_M4_08, spr_ForestNew_near_M4_09, spr_ForestNew_near_M4_10, spr_ForestNew_near_M4_11, spr_ForestNew_near_M4_12, spr_ForestNew_near_M4_13, spr_ForestNew_near_M4_14]};
    static _nearN1 = {group:"ForestNew_near_N1", strips:[spr_ForestNew_near_N1_00, spr_ForestNew_near_N1_01, spr_ForestNew_near_N1_02, spr_ForestNew_near_N1_03, spr_ForestNew_near_N1_04, spr_ForestNew_near_N1_05, spr_ForestNew_near_N1_06, spr_ForestNew_near_N1_07, spr_ForestNew_near_N1_08, spr_ForestNew_near_N1_09, spr_ForestNew_near_N1_10, spr_ForestNew_near_N1_11, spr_ForestNew_near_N1_12, spr_ForestNew_near_N1_13, spr_ForestNew_near_N1_14]};
    static _nearN2 = {group:"ForestNew_near_N2", strips:[spr_ForestNew_near_N2_00, spr_ForestNew_near_N2_01, spr_ForestNew_near_N2_02, spr_ForestNew_near_N2_03, spr_ForestNew_near_N2_04, spr_ForestNew_near_N2_05, spr_ForestNew_near_N2_06, spr_ForestNew_near_N2_07, spr_ForestNew_near_N2_08, spr_ForestNew_near_N2_09, spr_ForestNew_near_N2_10, spr_ForestNew_near_N2_11, spr_ForestNew_near_N2_12, spr_ForestNew_near_N2_13, spr_ForestNew_near_N2_14]};
    static _nearN3 = {group:"ForestNew_near_N3", strips:[spr_ForestNew_near_N3_00, spr_ForestNew_near_N3_01, spr_ForestNew_near_N3_02, spr_ForestNew_near_N3_03, spr_ForestNew_near_N3_04, spr_ForestNew_near_N3_05, spr_ForestNew_near_N3_06, spr_ForestNew_near_N3_07, spr_ForestNew_near_N3_08, spr_ForestNew_near_N3_09, spr_ForestNew_near_N3_10, spr_ForestNew_near_N3_11, spr_ForestNew_near_N3_12, spr_ForestNew_near_N3_13, spr_ForestNew_near_N3_14]};
    static _nearN4 = {group:"ForestNew_near_N4", strips:[spr_ForestNew_near_N4_00, spr_ForestNew_near_N4_01, spr_ForestNew_near_N4_02, spr_ForestNew_near_N4_03, spr_ForestNew_near_N4_04, spr_ForestNew_near_N4_05, spr_ForestNew_near_N4_06, spr_ForestNew_near_N4_07, spr_ForestNew_near_N4_08, spr_ForestNew_near_N4_09, spr_ForestNew_near_N4_10, spr_ForestNew_near_N4_11, spr_ForestNew_near_N4_12, spr_ForestNew_near_N4_13, spr_ForestNew_near_N4_14]};
    if (_distant)
    {
        switch (_phase)
        {
            case 0: return _distantD;
            case 1: return _distantM;
            case 2: return _distantN;
        }
    }
    switch (_phase * 4 + clamp(_stage, 1, 4) - 1)
    {
        case 0: return _nearD1;
        case 1: return _nearD2;
        case 2: return _nearD3;
        case 3: return _nearD4;
        case 4: return _nearM1;
        case 5: return _nearM2;
        case 6: return _nearM3;
        case 7: return _nearM4;
        case 8: return _nearN1;
        case 9: return _nearN2;
        case 10: return _nearN3;
        case 11: return _nearN4;
    }
    return _nearD1;
}

function ForestWindLightCoefficients(_distant, _phase)
{
    static _nearM = [0.03055559341, 0.02233188063, -0.1371198079, 0.3808781751, 0.06358437338, -0.004208545359, 0.1268934402, 0.3335967646, 0.001569742734, -0.1826001238, 0.194648252, 1.766564942, 0.3986098023, 0.001341535074, -0.01202681995, 0.1117489367, 0.1513732124, 0.009390522216, 0.3915002495, -0.05490329444, -1.918616789, -0.1204587013, 0.0243857687, -0.004419562078, 0.3775958608, -0.0003182644917, -0.02219586763, -0.4171144914, -0.1925240205, 0.01996588641];
    static _nearN = [-0.01216878431, -0.01359648717, -0.04800131446, -0.1299727651, 0.08207411842, 0.227702834, -0.002746625882, -0.2388056662, -0.2758857434, 0.06217678185, 0.210708177, 0.7054675269, 0.4019343688, -0.1767867772, -0.4891423701, -0.1692678861, 0.263708074, -0.4467553025, 0.01615779508, 0.1076461371, 0.3141492157, 0.1880211287, 0.4472255269, 1.16764925, -0.3033604419, -0.4124768083, -1.105518279, 0.3223992631, 0.3432311369, 1.10112091];
    static _distantM = [0.1060576654, -0.05323599052, 0.1172658692, 0.08544327189, -0.1880105074, 0.03003384107, 0.001926863243, 0.8324443072, -0.1540513587, -0.1512461713, -0.1144549666, 0.6151734901, 1.113875441, 0.164743717, 0.2424376817, 0.07467863146, -0.1382750096, 0.2700624938, 0.01430331079, 0.05852198302, -0.106702538, -0.447372988, -0.232855309, -0.5475995524, 0.09304579984, 0.2659124718, 0.1670464915, -0.02536568917, -0.2060525286, -0.1972386821];
    static _distantN = [0.01241347711, 0.07084829342, 0.1270826119, -0.09385144143, -0.1336805567, 0.07047877224, 0.0363817035, 0.02699097476, -0.1245187706, -0.05980440344, -0.04456139886, 0.482073744, 0.3023332487, 0.1686306602, 0.2845315983, 0.03783476987, 0.2430124067, 0.5281708716, 0.02398010876, 0.01768575883, -0.03156994701, -0.04257759618, -0.03470685186, -0.8255954873, 0.00587168031, 0.1024896064, 0.4535759518, -0.02354574485, -0.07437906799, -0.546329553];
    if (_distant) return _phase == 1 ? _distantM : _distantN;
    return _phase == 1 ? _nearM : _nearN;
}

function ForestWindActive()
{
    return room == Forest && variable_global_exists("day") && variable_global_exists("time")
        && global.day >= 0 && global.day <= 7 && global.time >= 0 && global.time <= 6;
}

function ForestWindRoomStart()
{
    if (room != Forest || id != instance_find(obj_BackGroundMovement, 0)) return;
    wind_started = current_time;
    wind_back_layer = layer_get_id("Background_Back");
    if (wind_back_layer != -1) layer_script_begin(wind_back_layer, ForestWindDeepDraw);
    if (mid_chunk_layer != -1) layer_script_begin(mid_chunk_layer, ForestWindNearDraw);
}

function ForestWindPrepare()
{
    if (!ForestWindActive() || id != instance_find(obj_BackGroundMovement, 0)) return;
    if (wind_back_layer == -1 || !layer_get_visible(wind_back_layer)) return;
    var _element = layer_background_get_id(wind_back_layer);
    if (_element == -1 || !layer_background_get_visible(_element)) return;
    wind_back_element = _element;
    layer_background_visible(_element, false);
}

function ForestWindRestore()
{
    if (wind_back_element == -1) return;
    if (room == Forest && wind_back_layer == layer_get_id("Background_Back"))
    {
        if (wind_back_element == layer_background_get_id(wind_back_layer))
            layer_background_visible(wind_back_element, true);
    }
    wind_back_element = -1;
}

function ForestWindNearDraw()
{
    if (!ForestWindActive()) MidgroundChunksLayerDraw();
}

function ForestWindForegroundDraw(_scenery)
{
    return ForestRowsDraw(_scenery, false);
}

function ForestWindDeepDraw()
{
    if (!ForestWindActive() || event_type != ev_draw || event_number != ev_draw_normal) return;
    var _owner = instance_find(obj_BackGroundMovement, 0);
    if (!instance_exists(_owner)) return;
    with (_owner)
    {
        if (wind_back_element != -1 && layer_get_visible(wind_back_layer))
        {
            var _view = WetlandView();
            var _row_y = layer_get_y(wind_back_layer);
            WetlandDrawPlane(3, WetlandHorizonOrigin(_view[0]), _row_y);
            WetlandDrawPlane(0, WetlandFarOrigin(layer_get_x(wind_back_layer)), _row_y);
        }
    }
}

function ForestWindDraw(_distant, _layer, _element, _world_x = undefined, _world_y = undefined)
{
    static _deep = [spr_Wind_distant_00, spr_Wind_distant_01, spr_Wind_distant_02, spr_Wind_distant_03, spr_Wind_distant_04, spr_Wind_distant_05, spr_Wind_distant_06, spr_Wind_distant_07, spr_Wind_distant_08, spr_Wind_distant_09, spr_Wind_distant_10, spr_Wind_distant_11, spr_Wind_distant_12, spr_Wind_distant_13, spr_Wind_distant_14];
    static _deep_data = [spr_WindData_distant_00, spr_WindData_distant_01, spr_WindData_distant_02, spr_WindData_distant_03, spr_WindData_distant_04, spr_WindData_distant_05, spr_WindData_distant_06, spr_WindData_distant_07, spr_WindData_distant_08, spr_WindData_distant_09, spr_WindData_distant_10, spr_WindData_distant_11, spr_WindData_distant_12, spr_WindData_distant_13, spr_WindData_distant_14];
    static _near = [spr_Wind_near_00, spr_Wind_near_01, spr_Wind_near_02, spr_Wind_near_03, spr_Wind_near_04, spr_Wind_near_05, spr_Wind_near_06, spr_Wind_near_07, spr_Wind_near_08, spr_Wind_near_09, spr_Wind_near_10, spr_Wind_near_11, spr_Wind_near_12, spr_Wind_near_13, spr_Wind_near_14];
    static _near_data = [spr_WindData_near_00, spr_WindData_near_01, spr_WindData_near_02, spr_WindData_near_03, spr_WindData_near_04, spr_WindData_near_05, spr_WindData_near_06, spr_WindData_near_07, spr_WindData_near_08, spr_WindData_near_09, spr_WindData_near_10, spr_WindData_near_11, spr_WindData_near_12, spr_WindData_near_13, spr_WindData_near_14];
    static _map_sampler = shader_get_sampler_index(sh_ForestWind, "u_data");
    static _base_uv = shader_get_uniform(sh_ForestWind, "u_base_uv");
    static _data_uv = shader_get_uniform(sh_ForestWind, "u_data_uv");
    static _data_height = shader_get_uniform(sh_ForestWind, "u_data_height");
    static _clock = shader_get_uniform(sh_ForestWind, "u_clock");
    static _depth = shader_get_uniform(sh_ForestWind, "u_distant");

    var _phase = ForestWindPhase();
    var _stage = _distant ? 1 : ForestWindStage(layer_background_get_sprite(_element));
    var _layout = ForestWindLayout(_distant, _phase, _stage);
    var _strips = _layout.strips;
    var _data = _distant ? _deep_data : _near_data;
    var _view = MidgroundChunksView();
    var _x = is_undefined(_world_x) ? layer_get_x(_layer) : _world_x;
    var _y = is_undefined(_world_y) ? layer_get_y(_layer) - (_distant ? 0 : 150) : _world_y;
    // The old distant bank sat below the smaller middle grove. Reduce the whole
    // painting uniformly; its source art, phase palettes and leaf data stay exact.
    var _scale = _distant ? 0.6 : 1;
    var _core = 1000 * _scale;
    var _first = floor((_view[0] - _x) / _core);
    var _last = floor((_view[0] + _view[2] - _x) / _core);
    var _blend = layer_background_get_blend(_element);
    var _alpha = layer_background_get_alpha(_element);
    var _time = ((current_time - wind_started) / 1000) mod 30;
    var _filter = gpu_get_texfilter();
    gpu_set_texfilter(false);

    var _animate = shader_is_compiled(sh_ForestWind) && shader_current() == -1
        && ((_time >= 2 && _time < 8.8) || (_time >= 16 && _time < 24.3));
    if (_animate)
    {
        shader_set(sh_ForestWind);
        shader_set_uniform_f(_clock, _time);
        shader_set_uniform_f(shader_get_uniform(sh_ForestWind, "u_phase"), _phase);
        shader_set_uniform_f(shader_get_uniform(sh_ForestWind, "u_stage"), _stage);
        if (_phase > 0)
        {
            var _coefficients = ForestWindLightCoefficients(_distant, _phase);
            for (var _c = 0; _c < 10; _c++)
                shader_set_uniform_f(shader_get_uniform(sh_ForestWind, "u_light" + string(_c)),
                    _coefficients[_c * 3], _coefficients[_c * 3 + 1], _coefficients[_c * 3 + 2]);
        }
        shader_set_uniform_f(_depth, _distant ? 1 : 0);
    }
    for (var _i = _first; _i <= _last; _i++)
    {
        var _index = ((_i mod 15) + 15) mod 15;
        var _strip = _strips[_index];
        if (_animate)
        {
            var _lookup = _data[_index];
            var _uv = sprite_get_uvs(_strip, 0);
            var _uv_lookup = sprite_get_uvs(_lookup, 0);
            shader_set_uniform_f(_base_uv, _uv[0], _uv[1], _uv[2], _uv[3]);
            shader_set_uniform_f(_data_uv, _uv_lookup[0], _uv_lookup[1], _uv_lookup[2], _uv_lookup[3]);
            shader_set_uniform_f(_data_height, sprite_get_height(_lookup));
            texture_set_stage(_map_sampler, sprite_get_texture(_lookup, 0));
        }
        draw_sprite_general(_strip, 0, 1, 0, 1000, 1500, _x + _i * _core, _y,
            _scale, _scale, 0, _blend, _blend, _blend, _blend, _alpha);
        // Opaque coverage under the near soil. Extend only the final water-edge
        // scanline; never repeat roots, trunks or sky below the smaller card.
        var _bottom = _y + 1500 * _scale;
        if (_distant && _bottom < _view[1] + _view[3])
            draw_sprite_general(_strip, 0, 1, 1499, 1000, 1,
                _x + _i * _core, _bottom, _scale, _view[1]+_view[3]-_bottom,
                0, _blend, _blend, _blend, _blend, _alpha);
    }
    if (_animate) shader_reset();
    gpu_set_texfilter(_filter);
}
