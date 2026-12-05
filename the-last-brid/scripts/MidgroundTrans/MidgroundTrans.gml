function BackgroundTrans(smallDay, bigDay, smallTime, bigTime, Sprite, Background)
{
    if (global.day < smallDay || global.day > bigDay
        || global.time < smallTime || global.time > bigTime) return;
    var _layer = layer_get_id(Background);
    if (_layer == -1) return;
    var _background = layer_background_get_id(_layer);
    if (_background == -1) return;
    if (layer_background_get_sprite(_background) != Sprite)
        layer_background_sprite(_background, Sprite);
    // Only the named layer is changed. Never assign this panoramic art to the caller.
}
