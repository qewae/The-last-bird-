/// Pixel-stepped visual motion only. World anchors and interactions stay fixed.
function ForestAmbientTime()
{
    return floor(current_time * .008) / 8;
}

function ForestAmbientBind(_middle, _section)
{
    static _front=[spr_AmbientFront_00,spr_AmbientFront_01,spr_AmbientFront_02,spr_AmbientFront_03,spr_AmbientFront_04,spr_AmbientFront_05,spr_AmbientFront_06,spr_AmbientFront_07,spr_AmbientFront_08,spr_AmbientFront_09,spr_AmbientFront_10,spr_AmbientFront_11,spr_AmbientFront_12,spr_AmbientFront_13,spr_AmbientFront_14];
    static _rear=[spr_AmbientMiddle_00,spr_AmbientMiddle_01,spr_AmbientMiddle_02,spr_AmbientMiddle_03,spr_AmbientMiddle_04,spr_AmbientMiddle_05,spr_AmbientMiddle_06,spr_AmbientMiddle_07,spr_AmbientMiddle_08,spr_AmbientMiddle_09,spr_AmbientMiddle_10,spr_AmbientMiddle_11,spr_AmbientMiddle_12,spr_AmbientMiddle_13,spr_AmbientMiddle_14];
    var _maps=_middle?_rear:_front;
    var _map=_maps[_section];
    var _uv=sprite_get_uvs(_map,0);
    texture_set_stage(shader_get_sampler_index(sh_ForestRowWind,"u_control"),sprite_get_texture(_map,0));
    shader_set_uniform_f(shader_get_uniform(sh_ForestRowWind,"u_control_uv"),_uv[0],_uv[1],_uv[2],_uv[3]);
    shader_set_uniform_f(shader_get_uniform(sh_ForestRowWind,"u_section_x"),_section*1000-1);
    shader_set_uniform_f(shader_get_uniform(sh_ForestRowWind,"u_ambient_time"),ForestAmbientTime());
}

function ForestAmbientTreeDraw()
{
    if(room!=Forest || !ForestWindActive() || shader_current()!=-1
        || !shader_is_compiled(sh_ForestTreeWind)) {draw_self();return;}
    var _map=-1;
    switch(sprite_index)
    {
        case spr_Tree1D:case spr_Tree1M:case spr_Tree1N:_map=spr_AmbientTree1;break;
        case spr_Tree2D:case spr_Tree2M:case spr_Tree2N:_map=spr_AmbientTree2;break;
        case spr_Tree3D:case spr_Tree3M:case spr_Tree3N:_map=spr_AmbientTree3;break;
    }
    if(_map==-1){draw_self();return;}
    var _filter=gpu_get_texfilter();gpu_set_texfilter(false);
    var _uv=sprite_get_uvs(sprite_index,image_index);var _muv=sprite_get_uvs(_map,0);
    var _w=sprite_get_width(sprite_index);var _h=sprite_get_height(sprite_index);
    shader_set(sh_ForestTreeWind);
    texture_set_stage(shader_get_sampler_index(sh_ForestTreeWind,"u_control"),sprite_get_texture(_map,0));
    shader_set_uniform_f(shader_get_uniform(sh_ForestTreeWind,"u_control_uv"),_muv[0],_muv[1],_muv[2],_muv[3]);
    shader_set_uniform_f(shader_get_uniform(sh_ForestTreeWind,"u_base_uv"),_uv[0],_uv[1],_uv[2],_uv[3]);
    // sprite_get_uvs offsets are pixels; saved width/height are percentages.
    shader_set_uniform_f(shader_get_uniform(sh_ForestTreeWind,"u_pixel_bounds"),_uv[4],_uv[5],_w*_uv[6],_h*_uv[7]);
    shader_set_uniform_f(shader_get_uniform(sh_ForestTreeWind,"u_size"),_w,_h);
    shader_set_uniform_f(shader_get_uniform(sh_ForestTreeWind,"u_ambient_time"),ForestAmbientTime());
    shader_set_uniform_f(shader_get_uniform(sh_ForestTreeWind,"u_world_x"),x);
    draw_self();shader_reset();gpu_set_texfilter(_filter);
}

/// Three brief rising scent ribbons mark an available food source.
/// Native line/square primitives keep this cue independent of sprite/physics state.
function RottenWoodScentDraw()
{
    var _old_color=draw_get_color();var _old_alpha=draw_get_alpha();
    var _phase=ForestWindPhase();
    var _color=_phase==0?make_color_rgb(232,105,98):(_phase==1?make_color_rgb(244,117,105):make_color_rgb(224,112,126));
    var _time=ForestAmbientTime();
    for(var _jet=0;_jet<3;_jet++)
    {
        var _age=frac(_time/3.4+_jet*.333+log_variant*.13);
        var _local_x=RottenWoodCueX(log_variant,_jet);
        var _base_y=RottenWoodLarvaSurface(log_variant,_local_x)-8;
        var _start_x=x+_local_x*image_xscale;
        var _start_y=y+_base_y*image_yscale-_age*95;
        var _fade=sin(_age*pi)*.78*image_alpha;
        draw_set_color(_color);
        for(var _seg=0;_seg<8;_seg++)
        {
            var _px=round((_start_x+sin(_time*2.0+_jet+_seg*.72)*(5+_age*8))/2)*2;
            var _py=round((_start_y-_seg*7)/2)*2;
            draw_set_alpha(_fade*(1-_seg/10));
            draw_rectangle(_px-4,_py-4,_px+4,_py+4,false);
        }
    }
    draw_set_color(_old_color);draw_set_alpha(_old_alpha);
}
