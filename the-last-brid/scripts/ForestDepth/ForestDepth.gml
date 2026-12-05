/// Rear scenery and independently placed foreground cutouts share original texels.
function ForestDepthPieces()
{
    static _pieces = [{id:1,tree_index:2,source_x:1107,bounds:[849,95,1510,1149],last_standing_stage:1},{id:2,tree_index:5,source_x:2632,bounds:[2390,126,2996,1155],last_standing_stage:3},{id:3,tree_index:10,source_x:4735,bounds:[4378,147,5122,1153],last_standing_stage:1},{id:4,tree_index:15,source_x:5865,bounds:[5680,25,6324,1161],last_standing_stage:3},{id:5,tree_index:18,source_x:8211,bounds:[7775,83,8438,1147],last_standing_stage:1},{id:6,tree_index:27,source_x:10228,bounds:[10050,4,10574,1163],last_standing_stage:2},{id:7,tree_index:42,source_x:14073,bounds:[13856,4,14442,1136],last_standing_stage:1},{id:8,tree_index:44,source_x:14837,bounds:[14542,213,15000,1163],last_standing_stage:3}];
    return _pieces;
}

function ForestDepthEnabled()
{
    if (!ForestWindActive() || !shader_is_compiled(sh_ForestDepth)) return false;
    var _layer = layer_get_id("Forest_Front");
    return _layer != -1 && layer_get_visible(_layer)
        && instance_exists(obj_ForestFrontPiece) && instance_exists(obj_forest)
        && obj_forest.visible;
}

/// The six existing large scenery trees are already individual native objects.
function ForestDepthDecorDraw(_scenery)
{
    if (!ForestWindActive() || !shader_is_compiled(sh_ForestObjectFade)
        || shader_current()!=-1) return false;
    var _bird=instance_find(obj_HunterDeath,0);
    if(!instance_exists(_bird))_bird=instance_find(obj_MainBird,0);
    var _bx=-100000;var _by=-100000;
    if(instance_exists(_bird)&&_bird.visible){_bx=_bird.x;_by=_bird.y-8;}
    shader_set(sh_ForestObjectFade);
    shader_set_uniform_f(shader_get_uniform(sh_ForestObjectFade,"u_bird"),_bx,_by,100,115);
    draw_self();shader_reset();return true;
}

function ForestDepthRearDraw(_scenery)
{
    if (!ForestDepthEnabled()) return false;
    return ForestDepthNativeDraw(0, _scenery.x, _scenery.y, 1);
}

function ForestDepthFrontDraw(_piece)
{
    if (!ForestDepthEnabled() || _piece.piece_id < 1) return;
    var _parts = ForestDepthPieces();
    if (_piece.piece_id > array_length(_parts)) return;
    var _part = _parts[_piece.piece_id - 1];
    var _owner = instance_find(obj_BackGroundMovement, 0);
    if (!instance_exists(_owner) || _owner.mid_chunk_background == -1) return;
    var _stage = ForestWindStage(layer_background_get_sprite(_owner.mid_chunk_background));
    if (_stage > _part.last_standing_stage) return;
    ForestDepthNativeDraw(_piece.piece_id, _piece.x - _part.source_x,
        _piece.y, _piece.image_alpha);
}

function ForestDepthNativeDraw(_piece, _world_x, _world_y, _piece_alpha)
{
    if (shader_current() != -1) return false;
    var _owner = instance_find(obj_BackGroundMovement, 0);
    if (!instance_exists(_owner) || !_owner.mid_chunk_suppressed
        || _owner.mid_chunk_background == -1
        || !layer_get_visible(_owner.mid_chunk_layer)) return false;
    static _leaf_data = [spr_WindData_near_00, spr_WindData_near_01,
        spr_WindData_near_02, spr_WindData_near_03, spr_WindData_near_04,
        spr_WindData_near_05, spr_WindData_near_06, spr_WindData_near_07,
        spr_WindData_near_08, spr_WindData_near_09, spr_WindData_near_10,
        spr_WindData_near_11, spr_WindData_near_12, spr_WindData_near_13,
        spr_WindData_near_14];
    static _depth_data = [spr_ForestDepthData_00, spr_ForestDepthData_01,
        spr_ForestDepthData_02, spr_ForestDepthData_03, spr_ForestDepthData_04,
        spr_ForestDepthData_05, spr_ForestDepthData_06, spr_ForestDepthData_07,
        spr_ForestDepthData_08, spr_ForestDepthData_09, spr_ForestDepthData_10,
        spr_ForestDepthData_11, spr_ForestDepthData_12, spr_ForestDepthData_13,
        spr_ForestDepthData_14];
    var _phase = ForestWindPhase();
    var _stage = ForestWindStage(layer_background_get_sprite(_owner.mid_chunk_background));
    var _layout = ForestWindLayout(false, _phase, _stage);
    var _view_rect = MidgroundChunksView();
    var _left = _view_rect[0] - _world_x;
    var _right = _left + _view_rect[2];
    if (_piece > 0)
    {
        var _part = ForestDepthPieces()[_piece - 1];
        if (_right < _part.bounds[0] || _left >= _part.bounds[2]
            || _view_rect[1] + _view_rect[3] < _world_y + _part.bounds[1]
            || _view_rect[1] >= _world_y + _part.bounds[3]) return true;
        _left = max(_left, _part.bounds[0]);
        _right = min(_right, _part.bounds[2] - 1);
    }
    var _first = max(0, floor(_left / 1000));
    var _last = min(14, floor(_right / 1000));
    var _clock = ((current_time - _owner.wind_started) / 1000) mod 30;
    var _wind = (_clock >= 2 && _clock < 8.8) || (_clock >= 16 && _clock < 24.3);
    var _filter = gpu_get_texfilter();
    gpu_set_texfilter(false);
    shader_set(sh_ForestDepth);
    shader_set_uniform_f(shader_get_uniform(sh_ForestDepth,"u_piece"), _piece);
    shader_set_uniform_f(shader_get_uniform(sh_ForestDepth,"u_phase"), _phase);
    shader_set_uniform_f(shader_get_uniform(sh_ForestDepth,"u_stage"), _stage);
    shader_set_uniform_f(shader_get_uniform(sh_ForestDepth,"u_distant"), 0);
    shader_set_uniform_f(shader_get_uniform(sh_ForestDepth,"u_clock"), _clock);
    shader_set_uniform_f(shader_get_uniform(sh_ForestDepth,"u_wind"), _wind);
    var _bird = instance_find(obj_HunterDeath,0);
    if (!instance_exists(_bird)) _bird = instance_find(obj_MainBird,0);
    var _bx = -100000; var _by = -100000;
    if (instance_exists(_bird) && _bird.visible) { _bx=_bird.x; _by=_bird.y-8; }
    shader_set_uniform_f(shader_get_uniform(sh_ForestDepth,"u_bird"), _bx,_by,100,115);
    if (_phase > 0)
    {
        var _coeff = ForestWindLightCoefficients(false,_phase);
        for (var _c=0;_c<10;_c++)
            shader_set_uniform_f(shader_get_uniform(sh_ForestDepth,"u_light"+string(_c)),
                _coeff[_c*3],_coeff[_c*3+1],_coeff[_c*3+2]);
    }
    var _blend = layer_background_get_blend(_owner.mid_chunk_background);
    var _alpha = layer_background_get_alpha(_owner.mid_chunk_background) * _piece_alpha;
    for (var _i=_first;_i<=_last;_i++)
    {
        var _strip=_layout.strips[_i]; var _leaf=_leaf_data[_i]; var _depth=_depth_data[_i];
        var _uv=sprite_get_uvs(_strip,0);var _luv=sprite_get_uvs(_leaf,0);var _duv=sprite_get_uvs(_depth,0);
        shader_set_uniform_f(shader_get_uniform(sh_ForestDepth,"u_base_uv"),_uv[0],_uv[1],_uv[2],_uv[3]);
        shader_set_uniform_f(shader_get_uniform(sh_ForestDepth,"u_data_uv"),_luv[0],_luv[1],_luv[2],_luv[3]);
        shader_set_uniform_f(shader_get_uniform(sh_ForestDepth,"u_depth_uv"),_duv[0],_duv[1],_duv[2],_duv[3]);
        shader_set_uniform_f(shader_get_uniform(sh_ForestDepth,"u_data_height"),sprite_get_height(_leaf));
        texture_set_stage(shader_get_sampler_index(sh_ForestDepth,"u_data"),sprite_get_texture(_leaf,0));
        texture_set_stage(shader_get_sampler_index(sh_ForestDepth,"u_depth_data"),sprite_get_texture(_depth,0));
        draw_sprite_general(_strip,0,1,0,1000,1500,_world_x+_i*1000,_world_y,
            1,1,0,_blend,_blend,_blend,_blend,_alpha);
    }
    shader_reset();gpu_set_texfilter(_filter);
    return true;
}
