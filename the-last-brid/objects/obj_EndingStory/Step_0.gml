if (film_active) {
    var _seconds = clamp(delta_time / 1000000, 0, 0.1);
    var _status = video_get_status();
    var _playing = _status == video_status_playing;
    var _paused = _status == video_status_paused;
    var _advance_held = keyboard_check(vk_space) || keyboard_check(vk_enter)
        || mouse_check_button(mb_left);
    var _skip_held = keyboard_check(vk_escape);

    if (!_advance_held && !_skip_held) film_input_armed = true;
    film_skip_seconds = film_input_armed && _skip_held
        ? film_skip_seconds + _seconds : 0;

    if (film_finished || film_skip_seconds >= 1) {
        close_film();
        Restart();
        room_goto(return_room);
        exit;
    }

    if (_playing && film_has_frame) {
        var _position = video_get_position();
        if (_position != film_last_position) {
            film_last_position = _position;
            film_wait_seconds = 0;
        }
        film_hint_seconds = max(0, film_hint_seconds - _seconds);
    }
    if (!_paused && window_has_focus()) film_wait_seconds += _seconds;

    if (film_failed || film_wait_seconds >= 10) {
        close_film();
        input_armed = false;
        exit;
    }

    var _toggle_pause = keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_enter)
        || mouse_check_button_pressed(mb_left);
    if (film_has_frame && film_input_armed && _toggle_pause) {
        if (_playing) video_pause();
        else if (_paused) video_resume();
        film_hint_seconds = 2;
    }
    exit;
}

var _pressed = mouse_check_button_pressed(mb_left)
    || keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_enter);
var _held = mouse_check_button(mb_left) || keyboard_check(vk_space) || keyboard_check(vk_enter);
// A new press is allowed if armed in the previous idle frame.
tick(delta_time / 1000000, _pressed, _held && !_pressed);
if (finished) {
    Restart();
    room_goto(return_room);
}
