/// Select only the lighting of the caller's current animal state.
function AnimalTimeLight(DaySprite, EveningSprite, NightSprite)
{
    var _selected = DaySprite;
    if (room == Forest && variable_global_exists("time"))
    {
        if (global.time >= 3 && global.time <= 4)
            _selected = EveningSprite;
        else if (global.time >= 5 && global.time <= 6)
            _selected = NightSprite;
    }

    if (sprite_index != _selected)
    {
        var _frame = image_index;
        var _speed = image_speed;
        sprite_index = _selected;
        image_index = _frame mod sprite_get_number(_selected);
        image_speed = _speed;
    }
    return _selected;
}
