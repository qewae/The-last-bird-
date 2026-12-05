enum HunterState { Dormant, Idle, Tracking, Locked, Cooldown }

function HunterDeathActive()
{
    return variable_global_exists("hunter_death_active") && global.hunter_death_active;
}

function HunterCheckpointFields()
{
    return ["day", "time", "timeDisplay", "feeding_time", "Hunger", "HungerCount",
        "Max_Hunger", "WormCount", "WormEaten", "WormMax", "WormSpawn", "WormSpawnVar",
        "BBird1", "BBirdDeath", "BBirdMaxHunger", "TreeNum", "DEnd", "TreeExplode",
        "transition_Day", "transition_Feed", "FinalTrans", "BirdFeedingT", "SY",
        "t1avl", "t2avl", "t3avl", "t4avl", "t5avl", "t6avl", "SpaceT", "YT", "ST"];
}

function HunterCheckpointCapture()
{
    if (room != Forest || HunterDeathActive()) return false;
    var _bird = instance_find(obj_MainBird, 0);
    if (!instance_exists(_bird) || global.time != 0) return false;
    var _names = HunterCheckpointFields();
    var _saved_names = [];
    var _values = [];
    for (var _i = 0; _i < array_length(_names); _i++)
    {
        var _name = _names[_i];
        if (variable_global_exists(_name))
        {
            array_push(_saved_names, _name);
            array_push(_values, variable_global_get(_name));
        }
    }
    var _spawn = {x:_bird.x, y:_bird.y, sx:_bird.image_xscale, sy:_bird.image_yscale};
    if (variable_global_exists("hunter_capture_pending") && global.hunter_capture_pending
        && variable_global_exists("hunter_spawn")) _spawn = global.hunter_spawn;
    global.hunter_checkpoint = {day:global.day, names:_saved_names, values:_values,
        x:_spawn.x, y:_spawn.y, sx:_spawn.sx, sy:_spawn.sy};
    global.hunter_capture_pending = false;
    return true;
}

function HunterCheckpointRoomStart()
{
    if (room != Forest) return;
    if (variable_global_exists("hunter_respawn_pending") && global.hunter_respawn_pending)
    {
        var _saved = global.hunter_checkpoint;
        var _keeper = instance_exists(global.hunter_respawn_owner) ? global.hunter_respawn_owner : id;
        if (id != _keeper) { instance_destroy(); return; }
        with (obj_MainBird) if (id != _keeper) instance_destroy();
        x = _saved.x;
        y = _saved.y;
        image_xscale = _saved.sx;
        image_yscale = _saved.sy;
        image_angle = 0;
        image_alpha = 1;
        visible = true;
        xspd = 0;
        yspd = 0;
        fly = false;
        trans = false;
        WingCD = false;
        SpaceBarCD = false;
        FkeyCD = false;
        for (var _i = 0; _i < 5; _i++) alarm[_i] = -1;
        sprite_index = spr_MainBird_stand;
        image_index = 0;
        global.start = false;
        global.hunter_respawn_pending = false;
        return;
    }
    var _new_day = !variable_global_exists("hunter_checkpoint")
        || is_undefined(global.hunter_checkpoint) || global.hunter_checkpoint.day != global.day;
    if (_new_day && global.time == 0)
    {
        global.hunter_capture_pending = true;
        global.hunter_spawn = {x:x, y:y, sx:image_xscale, sy:image_yscale};
    }
}

function HunterCheckpointEndStep()
{
    if (room == Forest && variable_global_exists("hunter_capture_pending")
        && global.hunter_capture_pending) HunterCheckpointCapture();
}

function HunterCheckpointRestore()
{
    if (!variable_global_exists("hunter_checkpoint") || is_undefined(global.hunter_checkpoint)) return false;
    var _saved = global.hunter_checkpoint;
    for (var _i = 0; _i < array_length(_saved.names); _i++)
        variable_global_set(_saved.names[_i], _saved.values[_i]);
    global.tree = noone;
    global.hunter_respawn_owner = instance_find(obj_MainBird, 0);
    global.death = false;
    global.start = false;
    global.hunter_death_active = false;
    global.hunter_capture_pending = false;
    global.hunter_respawn_pending = true;
    return true;
}

function HunterVisible(_mx, _my)
{
    if (!view_enabled || view_camera[0] == -1) return true;
    var _camera = view_camera[0];
    var _cx = camera_get_view_x(_camera);
    var _cy = camera_get_view_y(_camera);
    return _mx >= _cx + 48 && _mx <= _cx + camera_get_view_width(_camera) - 48
        && _my >= _cy + 48 && _my <= _cy + camera_get_view_height(_camera) - 48;
}

function HunterReset()
{
    state = HunterState.Idle;
    state_time = 0;
    target = noone;
}

function HunterTick(_seconds)
{
    var _enabled = room == Forest && variable_global_exists("day") && global.day >= spawn_day;
    visible = _enabled;
    if (!_enabled)
    {
        state = HunterState.Dormant;
        target = noone;
        state_time = 0;
        return;
    }
    AnimalTimeLight(spr_HunterBody, spr_HunterBody_M, spr_HunterBody_N);
    if (HunterDeathActive() || (variable_global_exists("transition_Day") && global.transition_Day))
    {
        HunterReset();
        return;
    }
    if (state == HunterState.Dormant) HunterReset();
    if (state == HunterState.Cooldown)
    {
        state_time += _seconds;
        if (state_time >= reload_seconds) HunterReset();
        return;
    }
    var _bird = state == HunterState.Idle ? instance_nearest(x, y, obj_MainBird) : target;
    var _mx = x - facing * 15;
    var _my = y - shoulder_height;
    var _valid = instance_exists(_bird);
    if (_valid)
    {
        var _bx = (_bird.bbox_left + _bird.bbox_right) / 2;
        var _by = (_bird.bbox_top + _bird.bbox_bottom) / 2;
        var _range = state == HunterState.Idle ? detect_radius : release_radius;
        _valid = _bird.visible && _bird.sprite_index != spr_blank
            && point_distance(_mx, _my, _bx, _by) <= _range
            && HunterVisible(_mx, _my)
            && collision_line(_mx, _my, _bx, _by, obj_wall, false, true) == noone;
    }
    if (!_valid)
    {
        HunterReset();
        return;
    }
    if (state == HunterState.Idle)
    {
        target = _bird;
        state = HunterState.Tracking;
        state_time = 0;
    }
    if (state == HunterState.Tracking)
    {
        facing = _bx >= _mx ? 1 : -1;
        image_xscale = facing;
        _mx = x - facing * 15;
        aim_angle = point_direction(_mx, _my, _bx, _by);
        state_time += _seconds;
        if (state_time >= track_seconds)
        {
            locked_angle = aim_angle;
            locked_distance = point_distance(_mx, _my, _bx, _by);
            state = HunterState.Locked;
            state_time = 0;
            audio_play_sound(snd_HunterLock, 1, false);
        }
        return;
    }
    if (state == HunterState.Locked)
    {
        state_time += _seconds;
        if (state_time >= lock_seconds)
        {
            var _bullet = instance_create_depth(_mx + lengthdir_x(barrel_length, locked_angle),
                _my + lengthdir_y(barrel_length, locked_angle), -310, obj_HunterBullet);
            _bullet.travel_angle = locked_angle;
            _bullet.owner = id;
            state = HunterState.Cooldown;
            state_time = 0;
            flash_time = 0.10;
            audio_play_sound(snd_HunterShot, 1, false);
        }
    }
}

// Entry fraction for a swept segment against a bounding box. This prevents
// fast bullets from skipping the bird and resolves walls before targets.
function HunterSegmentBox(_x0, _y0, _x1, _y1, _left, _top, _right, _bottom)
{
    var _enter = 0;
    var _leave = 1;
    var _starts = [_x0, _y0];
    var _steps = [_x1 - _x0, _y1 - _y0];
    var _low = [_left, _top];
    var _high = [_right, _bottom];
    for (var _axis = 0; _axis < 2; _axis++)
    {
        if (abs(_steps[_axis]) < 0.00001)
        {
            if (_starts[_axis] < _low[_axis] || _starts[_axis] > _high[_axis]) return -1;
        }
        else
        {
            var _a = (_low[_axis] - _starts[_axis]) / _steps[_axis];
            var _b = (_high[_axis] - _starts[_axis]) / _steps[_axis];
            _enter = max(_enter, min(_a, _b));
            _leave = min(_leave, max(_a, _b));
            if (_enter > _leave) return -1;
        }
    }
    return _enter;
}

function HunterBulletTick(_seconds)
{
    if (room != Forest || HunterDeathActive() || global.day < 4
        || (variable_global_exists("transition_Day") && global.transition_Day))
    {
        instance_destroy();
        return;
    }
    var _next_x = x + lengthdir_x(travel_speed * _seconds, travel_angle);
    var _next_y = y + lengthdir_y(travel_speed * _seconds, travel_angle);
    var _best = 2;
    var _victim = noone;
    for (var _i = 0; _i < instance_number(obj_MainBird); _i++)
    {
        var _bird = instance_find(obj_MainBird, _i);
        if (!_bird.visible) continue;
        var _hit = HunterSegmentBox(x, y, _next_x, _next_y,
            _bird.bbox_left - 2, _bird.bbox_top - 2, _bird.bbox_right + 2, _bird.bbox_bottom + 2);
        if (_hit >= 0 && _hit < _best) { _best = _hit; _victim = _bird; }
    }
    for (var _i = 0; _i < instance_number(obj_wall); _i++)
    {
        var _wall = instance_find(obj_wall, _i);
        var _hit = HunterSegmentBox(x, y, _next_x, _next_y,
            _wall.bbox_left, _wall.bbox_top, _wall.bbox_right, _wall.bbox_bottom);
        if (_hit >= 0 && _hit <= _best) { _best = _hit; _victim = noone; }
    }
    if (_best <= 1)
    {
        x = lerp(x, _next_x, _best);
        y = lerp(y, _next_y, _best);
        if (_victim != noone) HunterDeathBegin(_victim);
        instance_destroy();
        return;
    }
    previous_x = x;
    previous_y = y;
    x = _next_x;
    y = _next_y;
    age += _seconds;
    if (age >= 2.5 || x < -64 || x > room_width + 64 || y < -64 || y > room_height + 64)
        instance_destroy();
}

function HunterDeathBegin(_bird)
{
    if (room != Forest || HunterDeathActive() || !instance_exists(_bird)) return false;
    if (!variable_global_exists("hunter_checkpoint") || is_undefined(global.hunter_checkpoint)
        || global.hunter_checkpoint.day != global.day) return false;
    global.hunter_death_active = true;
    var _death = instance_create_depth(_bird.x, _bird.y, -10000, obj_HunterDeath);
    _death.bird = _bird;
    _death.facing = _bird.xspd < 0 ? -1 : 1;
    with (_death) AnimalTimeLight(spr_BirdShot, spr_BirdShot_M, spr_BirdShot_N);
    var _ground_offset = _death.grounded_offset;
    _death.ground_y = clamp(max(1220, _bird.y + _ground_offset + 8), 0, room_height - 32);
    _bird.visible = false;
    _bird.xspd = 0;
    _bird.yspd = 0;
    _bird.fly = false;
    _bird.trans = false;
    for (var _i = 0; _i < 5; _i++) _bird.alarm[_i] = -1;
    with (obj_Tree) alarm[0] = -1;
    if (view_enabled && view_camera[0] != -1)
    {
        _death.camera_id = view_camera[0];
        _death.camera_target = camera_get_view_target(_death.camera_id);
        _death.camera_width = camera_get_view_width(_death.camera_id);
        _death.camera_height = camera_get_view_height(_death.camera_id);
        camera_set_view_target(_death.camera_id, noone);
        // Follow the fall with a smooth vertical move, preserving the current view size.
        _death.camera_x = camera_get_view_x(_death.camera_id);
        _death.camera_y = camera_get_view_y(_death.camera_id);
    }
    return true;
}

function HunterDeathTick(_seconds)
{
    if (room != Forest) { instance_destroy(); return; }
    age += _seconds;
    if (!landed)
    {
        fall_speed += 1000 * _seconds;
        y += fall_speed * _seconds;
        image_index = age < 0.12 ? 0 : (age < 0.28 ? 1 : 2);
        // The shared sprite bounds include padding and other poses. Land the
        // final pose's lowest visible pixel on the ground instead.
        var _bottom = grounded_offset;
        if (y + _bottom >= ground_y)
        {
            y = ground_y - _bottom;
            image_index = 3;
            landed = true;
            landed_time = 0;
        }
    }
    else landed_time += _seconds;
    if (camera_id != -1 && view_enabled && view_camera[0] == camera_id)
    {
        var _goal_y = clamp(y - camera_height * 0.45, 0, max(0, room_height - camera_height));
        camera_y = lerp(camera_y, _goal_y, 1 - exp(-5 * _seconds));
        camera_set_view_pos(camera_id, camera_x, camera_y);
    }
    if (landed && landed_time >= 1.0)
    {
        HunterDeathRestoreCamera();
        if (HunterCheckpointRestore()) room_restart();
        else instance_destroy();
    }
}

function HunterDeathRestoreCamera()
{
    if (camera_id != -1 && view_enabled && view_camera[0] == camera_id)
    {
        camera_set_view_size(camera_id, camera_width, camera_height);
        camera_set_view_target(camera_id, camera_target);
    }
    camera_id = -1;
}
