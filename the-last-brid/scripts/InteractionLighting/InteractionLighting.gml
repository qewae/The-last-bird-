/// Fixed Forest lighting for interactive holes; geometry and collision are unchanged.
function TreeHoleLightingApply()
{
    return AnimalTimeLight(spr_TreeHole, spr_TreeHole_M, spr_TreeHole_N);
}

/// Freeze feeding lighting at nest-return time even after the next-day button resets the clock.
function FeedingLightingSprite(_day, _evening, _night)
{
    var _time = variable_global_exists("time") ? global.time : 0;
    if (variable_global_exists("feeding_time") && global.feeding_time >= 0)
        _time = global.feeding_time;
    if (_time >= 3 && _time <= 4) return _evening;
    if (_time >= 5 && _time <= 6) return _night;
    return _day;
}

/// Compatibility name retained; the baby now follows the saved day/evening/night phase.
function BabyBirdNightApply()
{
    var _sprite = global.BBirdDeath
        ? FeedingLightingSprite(spr_BabyDie, spr_BabyDie_M, spr_BabyDie_N)
        : FeedingLightingSprite(spr_BabyAlive, spr_BabyAlive_M, spr_BabyAlive_N);
    if (sprite_index != _sprite)
    {
        var _frame = image_index;
        var _speed = image_speed;
        sprite_index = _sprite;
        image_index = _frame mod sprite_get_number(_sprite);
        image_speed = _speed;
    }
}

function FeedingBackgroundApply()
{
    if (room == WormFeeding)
    {
        var _layer = layer_get_id("Background");
        if (_layer != -1)
        {
            var _background = layer_background_get_id(_layer);
            layer_background_sprite(_background,
                FeedingLightingSprite(spr_WordFeeding, spr_WordFeeding_M, spr_WordFeeding_N));
        }
    }
}


/// Outdoor home tree uses the same Forest phases as its surrounding scenery.
function HomeTreeLightingApply()
{
    return AnimalTimeLight(spr_houseTree, spr_houseTree_M, spr_houseTree_N);
}

function NestLightingApply()
{
    return AnimalTimeLight(spr_nest, spr_nest_M, spr_nest_N);
}
