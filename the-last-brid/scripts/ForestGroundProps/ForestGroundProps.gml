/// Ground-level props are world anchored; only lighting and leaf tips change.
function ForestGrassApply()
{
    static _sprites=[[spr_GroundGrass_00_D,spr_GroundGrass_00_M,spr_GroundGrass_00_N],[spr_GroundGrass_01_D,spr_GroundGrass_01_M,spr_GroundGrass_01_N],[spr_GroundGrass_02_D,spr_GroundGrass_02_M,spr_GroundGrass_02_N],[spr_GroundGrass_03_D,spr_GroundGrass_03_M,spr_GroundGrass_03_N],[spr_GroundGrass_04_D,spr_GroundGrass_04_M,spr_GroundGrass_04_N],[spr_GroundGrass_05_D,spr_GroundGrass_05_M,spr_GroundGrass_05_N],[spr_GroundGrass_06_D,spr_GroundGrass_06_M,spr_GroundGrass_06_N],[spr_GroundGrass_07_D,spr_GroundGrass_07_M,spr_GroundGrass_07_N],[spr_GroundGrass_08_D,spr_GroundGrass_08_M,spr_GroundGrass_08_N],[spr_GroundGrass_09_D,spr_GroundGrass_09_M,spr_GroundGrass_09_N],[spr_GroundGrass_10_D,spr_GroundGrass_10_M,spr_GroundGrass_10_N],[spr_GroundGrass_11_D,spr_GroundGrass_11_M,spr_GroundGrass_11_N],[spr_GroundGrass_12_D,spr_GroundGrass_12_M,spr_GroundGrass_12_N],[spr_GroundGrass_13_D,spr_GroundGrass_13_M,spr_GroundGrass_13_N],[spr_GroundGrass_14_D,spr_GroundGrass_14_M,spr_GroundGrass_14_N],[spr_GroundGrass_15_D,spr_GroundGrass_15_M,spr_GroundGrass_15_N],[spr_GroundGrass_16_D,spr_GroundGrass_16_M,spr_GroundGrass_16_N],[spr_GroundGrass_17_D,spr_GroundGrass_17_M,spr_GroundGrass_17_N]];
    sprite_index=_sprites[clamp(grass_index,0,17)][ForestWindPhase()];image_speed=0;image_index=(floor(current_time*.008)+grass_index*3) mod 12;
}
function ForestGrassDraw()
{
    var _filter=gpu_get_texfilter();gpu_set_texfilter(false);
    draw_self();gpu_set_texfilter(_filter);
}
function RottenWoodCueX(_variant,_index)
{
    static _x=[[-290,0,290],[-260,0,260],[-270,0,270]];
    return _x[clamp(_variant,0,2)][clamp(_index,0,2)];
}

function RottenWoodPerchPosition(_wood)
{
    var _surface=RottenWoodLarvaSurface(_wood.log_variant,0);
    var _foot=sprite_get_bbox_bottom(spr_MainBird_stand)+1-sprite_get_yoffset(spr_MainBird_stand);
    return [round(_wood.x),round(_wood.y+_surface*_wood.image_yscale-_foot)];
}
