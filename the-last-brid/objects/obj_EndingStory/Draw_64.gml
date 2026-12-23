if (film_active) {
    var _width = display_get_gui_width();
    var _height = display_get_gui_height();
    var _old_font = draw_get_font();
    var _old_color = draw_get_color();
    var _old_alpha = draw_get_alpha();
    var _old_halign = draw_get_halign();
    var _old_valign = draw_get_valign();

    draw_set_color(c_black);
    draw_set_alpha(1);
    draw_rectangle(0, 0, _width, _height, false);

    var _status = video_get_status();
    if (_status == video_status_playing) {
        var _frame = video_draw();
        switch (_frame[0]) {
            case 0:
                film_surface = _frame[1];
                if (surface_exists(film_surface)) film_has_frame = true;
                break;
            case -2:
                film_finished = true;
                break;
            case -1:
                // Some decoders report a temporary error during startup.
                if (film_has_frame) film_failed = true;
                break;
        }
    }

    var _scale = min(_width / 1366, _height / 768);
    var _left = (_width - 1366 * _scale) * 0.5;
    var _top = (_height - 768 * _scale) * 0.5;
    if (film_has_frame && surface_exists(film_surface)) {
        draw_surface_stretched_ext(film_surface, _left, _top,
            1366 * _scale, 768 * _scale, c_white, 1);
    }

    if (!film_has_frame || film_hint_seconds > 0 || film_skip_seconds > 0 || _status == video_status_paused) {
        var _label = "Space / click to pause   -   Hold Esc to skip";
        if (_status == video_status_paused) _label = "Space / click to resume   -   Hold Esc to skip";
        if (!film_has_frame) _label = "Loading film   -   Hold Esc to skip";
        if (film_skip_seconds > 0) _label = "Skipping   " + string(floor(film_skip_seconds * 100)) + "%";

        draw_set_font(UIFont);
        draw_set_halign(fa_right);
        draw_set_valign(fa_top);

        var _label_scale = 0.52 * _scale;
        var _right = _left + 1334 * _scale;
        var _label_top = _top + 27 * _scale;
        draw_set_color(c_black);
        draw_set_alpha(0.76);
        draw_roundrect(_right - string_width(_label) * _label_scale - 12 * _scale,
            _label_top - 6 * _scale, _right + 12 * _scale,
            _label_top + string_height(_label) * _label_scale + 6 * _scale, false);
        draw_set_alpha(1);
        draw_set_color(c_white);
        draw_text_transformed(_right, _label_top, _label, _label_scale, _label_scale, 0);
    }

    draw_set_font(_old_font);
    draw_set_halign(_old_halign);
    draw_set_valign(_old_valign);
    draw_set_color(_old_color);
    draw_set_alpha(_old_alpha);
    exit;
}

// GUI-space layout uses actual GUI dimensions; it does not change global GUI size.
var _w = display_get_gui_width();
var _h = display_get_gui_height();
var _old_font = draw_get_font();
var _old_color = draw_get_color();
var _old_alpha = draw_get_alpha();
var _old_halign = draw_get_halign();
var _old_valign = draw_get_valign();
draw_set_alpha(1);
draw_set_color(c_black);
draw_rectangle(0,0,_w,_h,false);

var _sprite = pages[page_index].picture;
var _band = _h * 0.72;
if (sprite_exists(_sprite)) {
    var _sw = sprite_get_width(_sprite);
    var _sh = sprite_get_height(_sprite);
    // Fit the entire extracted artwork above the narration; never stretch or cut it.
    var _scale = min(_w/_sw, _band/_sh);
    var _x = (_w-_sw*_scale)*0.5;
    var _y = (_band-_sh*_scale)*0.5;
    draw_sprite_ext(_sprite,0,_x,_y,_scale,_scale,0,c_white,1);
}
draw_set_color(make_color_rgb(5,13,22));
draw_set_alpha(0.94);
draw_rectangle(0,_band,_w,_h,false);
draw_set_alpha(1);
draw_set_font(UIFont);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(make_color_rgb(247,242,224));
var _margin = _w*0.045;
var _text = pages[page_index].text;
var _width = _w-_margin*2;
var _size = min(_w/1366,_h/768)*0.78;
var _available = (_h-_band)*0.58;
repeat (16) {
    if (string_height_ext(_text,-1,_width/_size)*_size <= _available) break;
    _size *= 0.94;
}
var _visible = string_copy(_text,1,floor(shown_characters));
draw_text_ext_transformed(_margin,_band+_h*.026,_visible,-1,_width/_size,_size,_size,0);
var _hint = shown_characters < string_length(_text)
    ? "Click / Space / Enter: reveal text"
    : (page_index == array_length(pages)-1 ? "Click / Space / Enter: return to menu" : "Click / Space / Enter: continue");
draw_set_halign(fa_right);
draw_set_valign(fa_bottom);
var _hint_scale = min(_w/1366,_h/768)*0.44;
draw_text_transformed(_w-_margin,_h-_h*.025,_hint,_hint_scale,_hint_scale,0);
if (fade_alpha > 0) {
    draw_set_color(c_black);
    draw_set_alpha(fade_alpha);
    draw_rectangle(0,0,_w,_h,false);
}
draw_set_font(_old_font);
draw_set_color(_old_color);
draw_set_alpha(_old_alpha);
draw_set_halign(_old_halign);
draw_set_valign(_old_valign);
