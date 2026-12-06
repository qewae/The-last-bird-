/// Two ordinary scenery instances own their row position, transform and draw order.
/// Native sections avoid the texture-page reduction of 15000px editor sprites.
function ForestRowsLayout(_stage)
{
    static _layouts = [{group:"ForestRow_D1", strips:[spr_ForestRow_D1_00,spr_ForestRow_D1_01,spr_ForestRow_D1_02,spr_ForestRow_D1_03,spr_ForestRow_D1_04,spr_ForestRow_D1_05,spr_ForestRow_D1_06,spr_ForestRow_D1_07,spr_ForestRow_D1_08,spr_ForestRow_D1_09,spr_ForestRow_D1_10,spr_ForestRow_D1_11,spr_ForestRow_D1_12,spr_ForestRow_D1_13,spr_ForestRow_D1_14]},
        {group:"ForestRow_D2", strips:[spr_ForestRow_D2_00,spr_ForestRow_D2_01,spr_ForestRow_D2_02,spr_ForestRow_D2_03,spr_ForestRow_D2_04,spr_ForestRow_D2_05,spr_ForestRow_D2_06,spr_ForestRow_D2_07,spr_ForestRow_D2_08,spr_ForestRow_D2_09,spr_ForestRow_D2_10,spr_ForestRow_D2_11,spr_ForestRow_D2_12,spr_ForestRow_D2_13,spr_ForestRow_D2_14]},
        {group:"ForestRow_D3", strips:[spr_ForestRow_D3_00,spr_ForestRow_D3_01,spr_ForestRow_D3_02,spr_ForestRow_D3_03,spr_ForestRow_D3_04,spr_ForestRow_D3_05,spr_ForestRow_D3_06,spr_ForestRow_D3_07,spr_ForestRow_D3_08,spr_ForestRow_D3_09,spr_ForestRow_D3_10,spr_ForestRow_D3_11,spr_ForestRow_D3_12,spr_ForestRow_D3_13,spr_ForestRow_D3_14]},
        {group:"ForestRow_D4", strips:[spr_ForestRow_D4_00,spr_ForestRow_D4_01,spr_ForestRow_D4_02,spr_ForestRow_D4_03,spr_ForestRow_D4_04,spr_ForestRow_D4_05,spr_ForestRow_D4_06,spr_ForestRow_D4_07,spr_ForestRow_D4_08,spr_ForestRow_D4_09,spr_ForestRow_D4_10,spr_ForestRow_D4_11,spr_ForestRow_D4_12,spr_ForestRow_D4_13,spr_ForestRow_D4_14]}];
    return _layouts[clamp(_stage, 1, 4)-1];
}

function ForestRowsDraw(_row, _middle)
{
    if (WetlandDrawRow(_row, _middle)) return true;
    if (!ForestWindActive() || shader_current() != -1) return false;
    var _layer = layer_get_id("Background_Mid");
    if (_layer == -1) return false;
    var _element = layer_background_get_id(_layer);
    if (_element == -1) return false;
    var _phase = ForestWindPhase();
    var _stage = ForestWindStage(layer_background_get_sprite(_element));
    var _layout = _middle ? ForestRowsLayout(_stage) : ForestWindLayout(false, _phase, _stage);
    static _middle_data = [spr_ForestRowWind_00,spr_ForestRowWind_01,spr_ForestRowWind_02,spr_ForestRowWind_03,spr_ForestRowWind_04,spr_ForestRowWind_05,spr_ForestRowWind_06,spr_ForestRowWind_07,spr_ForestRowWind_08,spr_ForestRowWind_09,spr_ForestRowWind_10,spr_ForestRowWind_11,spr_ForestRowWind_12,spr_ForestRowWind_13,spr_ForestRowWind_14];
    static _front_data = [spr_WindData_near_00,spr_WindData_near_01,spr_WindData_near_02,spr_WindData_near_03,spr_WindData_near_04,spr_WindData_near_05,spr_WindData_near_06,spr_WindData_near_07,spr_WindData_near_08,spr_WindData_near_09,spr_WindData_near_10,spr_WindData_near_11,spr_WindData_near_12,spr_WindData_near_13,spr_WindData_near_14];
    var _data = _middle ? _middle_data : _front_data;
    var _view = MidgroundChunksView();
    // Official GameMaker parallax construction, applied to object drawing:
    // layer_x does not move normal instances. r=1 keeps the gameplay front fixed.
    var _factor = _middle ? (variable_instance_exists(_row,"scenery_scroll_factor")
        ? clamp(_row.scenery_scroll_factor,0,1) : 0.625) : 1;
    var _origin_x = _row.x + round((1-_factor)*_view[0]);
    var _filter = gpu_get_texfilter();
    gpu_set_texfilter(false);
    var _owner = instance_find(obj_BackGroundMovement, 0);
    var _clock = instance_exists(_owner) ? ((current_time-_owner.wind_started)/1000) mod 30 : 0;
    var _shader = shader_is_compiled(sh_ForestRowWind);
    if (_shader)
    {
        shader_set(sh_ForestRowWind);
        shader_set_uniform_f(shader_get_uniform(sh_ForestRowWind,"u_clock"),_clock);
        shader_set_uniform_f(shader_get_uniform(sh_ForestRowWind,"u_phase"),_phase);
        shader_set_uniform_f(shader_get_uniform(sh_ForestRowWind,"u_stage"),_stage);
        shader_set_uniform_f(shader_get_uniform(sh_ForestRowWind,"u_distant"),0);
        shader_set_uniform_f(shader_get_uniform(sh_ForestRowWind,"u_base_day"),_middle ? 1 : 0);
        shader_set_uniform_f(shader_get_uniform(sh_ForestRowWind,"u_wind"),
            (_clock>=2 && _clock<8.8) || (_clock>=16 && _clock<24.3));
        if (_phase > 0)
        {
            var _coeff = ForestWindLightCoefficients(false,_phase);
            for (var _c=0;_c<10;_c++)
                shader_set_uniform_f(shader_get_uniform(sh_ForestRowWind,"u_light"+string(_c)),
                    _coeff[_c*3],_coeff[_c*3+1],_coeff[_c*3+2]);
        }
    }
    var _cos = dcos(_row.image_angle);
    var _sin = dsin(_row.image_angle);
    for (var _i=0;_i<15;_i++)
    {
        var _dx = _i*1000*_row.image_xscale;
        var _x = _origin_x+_dx*_cos;
        var _y = _row.y-_dx*_sin;
        if (_row.image_angle==0 && _row.image_xscale>0 && _row.image_yscale>0)
        {
            if (_x+1000*_row.image_xscale<=_view[0] || _x>=_view[0]+_view[2]
                || _y+1500*_row.image_yscale<=_view[1] || _y>=_view[1]+_view[3]) continue;
        }
        var _strip = _layout.strips[_i];
        if (_shader)
        {
            ForestAmbientBind(_middle,_i);
            var _lookup = _data[_i];
            var _uv = sprite_get_uvs(_strip,0);
            var _luv = sprite_get_uvs(_lookup,0);
            shader_set_uniform_f(shader_get_uniform(sh_ForestRowWind,"u_base_uv"),_uv[0],_uv[1],_uv[2],_uv[3]);
            shader_set_uniform_f(shader_get_uniform(sh_ForestRowWind,"u_data_uv"),_luv[0],_luv[1],_luv[2],_luv[3]);
            shader_set_uniform_f(shader_get_uniform(sh_ForestRowWind,"u_data_height"),sprite_get_height(_lookup));
            texture_set_stage(shader_get_sampler_index(sh_ForestRowWind,"u_data"),sprite_get_texture(_lookup,0));
        }
        draw_sprite_general(_strip,0,1,0,1000,1500,_x,_y,
            _row.image_xscale,_row.image_yscale,_row.image_angle,
            _row.image_blend,_row.image_blend,_row.image_blend,_row.image_blend,_row.image_alpha);
    }
    if (_shader) shader_reset();
    if (!_middle)
    {
        var _pond=[spr_ForestPondLoop_D,spr_ForestPondLoop_M,spr_ForestPondLoop_N][_phase];
        draw_sprite_ext(_pond,floor(current_time*.008) mod 12,
            _origin_x+10378*_row.image_xscale*_cos+1212*_row.image_yscale*_sin,
            _row.y-10378*_row.image_xscale*_sin+1212*_row.image_yscale*_cos,
            _row.image_xscale,_row.image_yscale,_row.image_angle,_row.image_blend,_row.image_alpha);
    }
    gpu_set_texfilter(_filter);
    return true;
}
