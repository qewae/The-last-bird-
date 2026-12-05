/// @function AnimalLightingSprite(current_sprite, phase)
/// @description Resolve the lighting variant while preserving species and animation state.
function AnimalLightingSprite(_sprite, _phase)
{
    switch (_sprite)
    {
        case spr_MainBird_left:
        case spr_MainBird_left_M:
        case spr_MainBird_left_N:
            if (_phase == 1) return spr_MainBird_left_M;
            if (_phase == 2) return spr_MainBird_left_N;
            return spr_MainBird_left;
        case spr_MainBird_right:
        case spr_MainBird_right_M:
        case spr_MainBird_right_N:
            if (_phase == 1) return spr_MainBird_right_M;
            if (_phase == 2) return spr_MainBird_right_N;
            return spr_MainBird_right;
        case spr_MainBird_stand:
        case spr_MainBird_stand_M:
        case spr_MainBird_stand_N:
            if (_phase == 1) return spr_MainBird_stand_M;
            if (_phase == 2) return spr_MainBird_stand_N;
            return spr_MainBird_stand;
        case spr_BabyBird:
        case spr_BabyBird_M:
        case spr_BabyBird_N:
            if (_phase == 1) return spr_BabyBird_M;
            if (_phase == 2) return spr_BabyBird_N;
            return spr_BabyBird;
        case spr_BabyAlive:
        case spr_BabyAlive_M:
        case spr_BabyAlive_N:
            if (_phase == 1) return spr_BabyAlive_M;
            if (_phase == 2) return spr_BabyAlive_N;
            return spr_BabyAlive;
        case spr_BabyDie:
        case spr_BabyDie_M:
        case spr_BabyDie_N:
            if (_phase == 1) return spr_BabyDie_M;
            if (_phase == 2) return spr_BabyDie_N;
            return spr_BabyDie;
        case spr_DeadBird:
        case spr_DeadBird_M:
        case spr_DeadBird_N:
            if (_phase == 1) return spr_DeadBird_M;
            if (_phase == 2) return spr_DeadBird_N;
            return spr_DeadBird;
        case spr_MenuBird:
        case spr_MenuBird_M:
        case spr_MenuBird_N:
            if (_phase == 1) return spr_MenuBird_M;
            if (_phase == 2) return spr_MenuBird_N;
            return spr_MenuBird;
        case spr_Screaming_Bird:
        case spr_Screaming_Bird_M:
        case spr_Screaming_Bird_N:
            if (_phase == 1) return spr_Screaming_Bird_M;
            if (_phase == 2) return spr_Screaming_Bird_N;
            return spr_Screaming_Bird;
        case spr_redBird:
        case spr_redBird_M:
        case spr_redBird_N:
            if (_phase == 1) return spr_redBird_M;
            if (_phase == 2) return spr_redBird_N;
            return spr_redBird;
        case spr_redBirdDown:
        case spr_redBirdDown_M:
        case spr_redBirdDown_N:
            if (_phase == 1) return spr_redBirdDown_M;
            if (_phase == 2) return spr_redBirdDown_N;
            return spr_redBirdDown;
        case spr_redBirdUp:
        case spr_redBirdUp_M:
        case spr_redBirdUp_N:
            if (_phase == 1) return spr_redBirdUp_M;
            if (_phase == 2) return spr_redBirdUp_N;
            return spr_redBirdUp;
        case spr_redBirdPick:
        case spr_redBirdPick_M:
        case spr_redBirdPick_N:
            if (_phase == 1) return spr_redBirdPick_M;
            if (_phase == 2) return spr_redBirdPick_N;
            return spr_redBirdPick;
        case spr_neighbird_left:
        case spr_neighbird_left_M:
        case spr_neighbird_left_N:
            if (_phase == 1) return spr_neighbird_left_M;
            if (_phase == 2) return spr_neighbird_left_N;
            return spr_neighbird_left;
        case spr_neighbird_right:
        case spr_neighbird_right_M:
        case spr_neighbird_right_N:
            if (_phase == 1) return spr_neighbird_right_M;
            if (_phase == 2) return spr_neighbird_right_N;
            return spr_neighbird_right;
        case spr_DNeighborBird:
        case spr_DNeighborBird_M:
        case spr_DNeighborBird_N:
            if (_phase == 1) return spr_DNeighborBird_M;
            if (_phase == 2) return spr_DNeighborBird_N;
            return spr_DNeighborBird;
        case spr_DRedBird:
        case spr_DRedBird_M:
        case spr_DRedBird_N:
            if (_phase == 1) return spr_DRedBird_M;
            if (_phase == 2) return spr_DRedBird_N;
            return spr_DRedBird;
        case spr_racoon:
        case spr_racoon_M:
        case spr_racoon_N:
            if (_phase == 1) return spr_racoon_M;
            if (_phase == 2) return spr_racoon_N;
            return spr_racoon;
        case spr_racoonWalk_Left:
        case spr_racoonWalk_Left_M:
        case spr_racoonWalk_Left_N:
            if (_phase == 1) return spr_racoonWalk_Left_M;
            if (_phase == 2) return spr_racoonWalk_Left_N;
            return spr_racoonWalk_Left;
        case spr_racoonWalk_Right:
        case spr_racoonWalk_Right_M:
        case spr_racoonWalk_Right_N:
            if (_phase == 1) return spr_racoonWalk_Right_M;
            if (_phase == 2) return spr_racoonWalk_Right_N;
            return spr_racoonWalk_Right;
        case spr_DRacoon:
        case spr_DRacoon_M:
        case spr_DRacoon_N:
            if (_phase == 1) return spr_DRacoon_M;
            if (_phase == 2) return spr_DRacoon_N;
            return spr_DRacoon;
        case spr_squirrel:
        case spr_squirrel_M:
        case spr_squirrel_N:
            if (_phase == 1) return spr_squirrel_M;
            if (_phase == 2) return spr_squirrel_N;
            return spr_squirrel;
        case spr_treeFrog:
        case spr_treeFrog_M:
        case spr_treeFrog_N:
            if (_phase == 1) return spr_treeFrog_M;
            if (_phase == 2) return spr_treeFrog_N;
            return spr_treeFrog;
        case spr_crocodile_left:
        case spr_crocodile_left_M:
        case spr_crocodile_left_N:
            if (_phase == 1) return spr_crocodile_left_M;
            if (_phase == 2) return spr_crocodile_left_N;
            return spr_crocodile_left;
        case spr_crocodile_right:
        case spr_crocodile_right_M:
        case spr_crocodile_right_N:
            if (_phase == 1) return spr_crocodile_right_M;
            if (_phase == 2) return spr_crocodile_right_N;
            return spr_crocodile_right;
        case spr_worm:
        case spr_worm_M:
        case spr_worm_N:
            if (_phase == 1) return spr_worm_M;
            if (_phase == 2) return spr_worm_N;
            return spr_worm;
        case spr_Worm1:
        case spr_Worm1_M:
        case spr_Worm1_N:
            if (_phase == 1) return spr_Worm1_M;
            if (_phase == 2) return spr_Worm1_N;
            return spr_Worm1;
        case spr_Worm2:
        case spr_Worm2_M:
        case spr_Worm2_N:
            if (_phase == 1) return spr_Worm2_M;
            if (_phase == 2) return spr_Worm2_N;
            return spr_Worm2;
        case spr_Worm3:
        case spr_Worm3_M:
        case spr_Worm3_N:
            if (_phase == 1) return spr_Worm3_M;
            if (_phase == 2) return spr_Worm3_N;
            return spr_Worm3;
        default: return _sprite;
    }
}

/// Apply after movement/death logic has chosen a sprite.
function AnimalLightingApply(_phase)
{
    var _lit_sprite = AnimalLightingSprite(sprite_index, _phase);
    if (_lit_sprite != sprite_index)
    {
        var _frame = image_index;
        var _speed = image_speed;
        sprite_index = _lit_sprite;
        image_index = _frame;
        image_speed = _speed;
    }
}


/// Forest scenery only: preserve each selected asset and its animation state.
function ForestSceneryLightingSprite(_sprite, _phase)
{
    switch (_sprite)
    {
        case spr_pond:
        case spr_pond_M:
        case spr_pond_N:
            if (_phase == 1) return spr_pond_M;
            if (_phase == 2) return spr_pond_N;
            return spr_pond;
        case spr_Truck:
        case spr_Truck_M:
        case spr_Truck_N:
            if (_phase == 1) return spr_Truck_M;
            if (_phase == 2) return spr_Truck_N;
            return spr_Truck;
        case spr_Wood:
        case spr_Wood_M:
        case spr_Wood_N:
            if (_phase == 1) return spr_Wood_M;
            if (_phase == 2) return spr_Wood_N;
            return spr_Wood;
        case spr_TireMark1:
        case spr_TireMark1_M:
        case spr_TireMark1_N:
            if (_phase == 1) return spr_TireMark1_M;
            if (_phase == 2) return spr_TireMark1_N;
            return spr_TireMark1;
        case spr_TireMark2:
        case spr_TireMark2_M:
        case spr_TireMark2_N:
            if (_phase == 1) return spr_TireMark2_M;
            if (_phase == 2) return spr_TireMark2_N;
            return spr_TireMark2;
        case spr_TreeCutted1:
        case spr_TreeCutted1_M:
        case spr_TreeCutted1_N:
            if (_phase == 1) return spr_TreeCutted1_M;
            if (_phase == 2) return spr_TreeCutted1_N;
            return spr_TreeCutted1;
        case spr_TreeCutted2:
        case spr_TreeCutted2_M:
        case spr_TreeCutted2_N:
            if (_phase == 1) return spr_TreeCutted2_M;
            if (_phase == 2) return spr_TreeCutted2_N;
            return spr_TreeCutted2;
        case spr_Tree1D:
        case spr_Tree1M:
        case spr_Tree1N:
            if (_phase == 1) return spr_Tree1M;
            if (_phase == 2) return spr_Tree1N;
            return spr_Tree1D;
        case spr_Tree2D:
        case spr_Tree2M:
        case spr_Tree2N:
            if (_phase == 1) return spr_Tree2M;
            if (_phase == 2) return spr_Tree2N;
            return spr_Tree2D;
        case spr_Tree3D:
        case spr_Tree3M:
        case spr_Tree3N:
            if (_phase == 1) return spr_Tree3M;
            if (_phase == 2) return spr_Tree3N;
            return spr_Tree3D;
        case spr_MainDeathTree:
        case spr_MainDeathTree_M:
        case spr_MainDeathTree_N:
            if (_phase == 1) return spr_MainDeathTree_M;
            if (_phase == 2) return spr_MainDeathTree_N;
            return spr_MainDeathTree;
        default: return _sprite;
    }
}

function ForestSceneryLightingApply(_phase)
{
    if (room != Forest) return;
    var _lit = ForestSceneryLightingSprite(sprite_index, _phase);
    if (_lit != sprite_index)
    {
        var _frame = image_index;
        var _speed = image_speed;
        sprite_index = _lit;
        image_index = _frame;
        image_speed = _speed;
    }
}
