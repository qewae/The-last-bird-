var _colour = draw_get_colour();
draw_set_colour(make_colour_rgb(255, 235, 150));
draw_line_width(previous_x, previous_y, x, y, 3);
draw_circle(x, y, 2, false);
draw_set_colour(_colour);
