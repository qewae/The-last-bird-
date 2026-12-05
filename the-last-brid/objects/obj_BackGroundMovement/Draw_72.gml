// Camera follow updates after normal Step. Use this frame's camera before scenery is drawn.
if (room == Forest && view_enabled && view_camera[0] != -1)
{
    var _camera_x = camera_get_view_x(view_camera[0]);
    var _mid = layer_get_id("Background_Mid");
    var _back = layer_get_id("Background_Back");
    if (_mid != -1) layer_x(_mid, ForestWindActive() ? 0 : round(_camera_x * 0.3));
    if (_back != -1) layer_x(_back, round(_camera_x * (ForestWindActive() ? 0.6 : 0.5)));
}

MidgroundChunksPrepare();

ForestWindPrepare();
