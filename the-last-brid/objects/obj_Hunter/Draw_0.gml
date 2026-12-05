var _old_colour = draw_get_colour();
var _old_alpha = draw_get_alpha();
draw_self();
var _gun = spr_HunterRifle;
if (global.time >= 3 && global.time <= 4) _gun = spr_HunterRifle_M;
else if (global.time >= 5 && global.time <= 6) _gun = spr_HunterRifle_N;
var _angle = facing == 1 ? 330 : 210;
if (state == HunterState.Tracking) _angle = aim_angle;
if (state == HunterState.Locked || state == HunterState.Cooldown) _angle = locked_angle;
var _gx = x - facing * 15;
var _gy = y - shoulder_height;
draw_sprite_ext(_gun, 0, _gx, _gy, 1, facing, _angle, c_white, 1);
if ((state == HunterState.Tracking || state == HunterState.Locked) && instance_exists(target))
{
    var _locked = state == HunterState.Locked;
    var _distance = _locked ? locked_distance : point_distance(_gx, _gy,
        (target.bbox_left + target.bbox_right) / 2, (target.bbox_top + target.bbox_bottom) / 2);
    draw_set_colour(_locked ? make_colour_rgb(255, 80, 65) : make_colour_rgb(255, 215, 80));
    draw_set_alpha(_locked ? 0.9 : 0.55);
    if (_locked)
        draw_line_width(_gx, _gy, _gx + lengthdir_x(release_radius, _angle),
            _gy + lengthdir_y(release_radius, _angle), 2);
    else
    {
        for (var _part = barrel_length; _part < detect_radius; _part += 40)
            draw_line(_gx + lengthdir_x(_part, _angle), _gy + lengthdir_y(_part, _angle),
                _gx + lengthdir_x(_part + 20, _angle), _gy + lengthdir_y(_part + 20, _angle));
    }
    var _rx = _gx + lengthdir_x(_distance, _angle);
    var _ry = _gy + lengthdir_y(_distance, _angle);
    draw_circle(_rx, _ry, 20, true);
    draw_line(_rx - 28, _ry, _rx - 12, _ry);
    draw_line(_rx + 12, _ry, _rx + 28, _ry);
    draw_line(_rx, _ry - 28, _rx, _ry - 12);
    draw_line(_rx, _ry + 12, _rx, _ry + 28);
    // Progress is readable without depending on the yellow/red distinction.
    var _progress = state_time / (_locked ? lock_seconds : track_seconds);
    draw_rectangle(x - 25, y - 290, x + 25, y - 284, true);
    draw_rectangle(x - 25, y - 290, x - 25 + 50 * clamp(_progress, 0, 1), y - 284, false);
}
if (flash_time > 0)
{
    draw_set_colour(make_colour_rgb(255, 235, 150));
    draw_set_alpha(1);
    draw_circle(_gx + lengthdir_x(barrel_length, locked_angle),
        _gy + lengthdir_y(barrel_length, locked_angle), 9, false);
}
draw_set_colour(_old_colour);
draw_set_alpha(_old_alpha);
