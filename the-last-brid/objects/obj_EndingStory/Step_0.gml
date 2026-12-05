var _pressed = mouse_check_button_pressed(mb_left)
    || keyboard_check_pressed(vk_space) || keyboard_check_pressed(vk_enter);
var _held = mouse_check_button(mb_left) || keyboard_check(vk_space) || keyboard_check(vk_enter);
// A new press is allowed if armed in the previous idle frame.
tick(delta_time / 1000000, _pressed, _held && !_pressed);
if (finished) {
    Restart();
    room_goto(return_room);
}
