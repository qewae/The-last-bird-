if (landed && landed_time > 0.55)
{
    var _alpha = draw_get_alpha();
    var _colour = draw_get_colour();
    draw_set_alpha(clamp((landed_time - 0.55) / 0.45, 0, 1));
    draw_set_colour(c_black);
    draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
    draw_set_colour(_colour);
    draw_set_alpha(_alpha);
}
