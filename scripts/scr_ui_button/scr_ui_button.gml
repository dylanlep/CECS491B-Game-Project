/// scr_ui_button
/// Reusable pixel-style buttons for menus (title screen, mode hub, shop).

/// Width a button needs to fit its label (8 px padding each side).
function ui_button_width(_label) {
    draw_set_font(fnt_pixel);
    return string_width(_label) + 16;
}

/// True if the mouse is inside the rectangle.
function ui_mouse_over(_x, _y, _w, _h) {
    return mouse_x >= _x && mouse_x <= _x + _w
        && mouse_y >= _y && mouse_y <= _y + _h;
}

/// Draws one button. _focused = true draws the highlighted (yellow) box.
function ui_button_draw(_x, _y, _w, _h, _label, _focused) {
    draw_set_font(fnt_pixel);
    draw_sprite_stretched(_focused ? spr_ui_box_focus : spr_ui_box, 0, _x, _y, _w, _h);

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(_focused ? c_yellow : c_white);
    draw_text(_x + _w / 2, _y + _h / 2, _label);

    // Reset so other objects aren't affected
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
}


/// Draws spr_ui_box (or the yellow focus box) at any size while keeping its
/// 2 px border sharp. draw_sprite_stretched scales the border too, so a big
/// panel ends up with a ~30 px grey frame; this draws it in 9 pieces instead.
function ui_box_draw(_x, _y, _w, _h, _focused = false) {
    var _spr = _focused ? spr_ui_box_focus : spr_ui_box;
    var _b   = 2;                                   // border size in the sprite
    var _sw  = sprite_get_width(_spr);
    var _sh  = sprite_get_height(_spr);
    var _mw  = _sw - _b * 2;
    var _mh  = _sh - _b * 2;
    var _xs  = (_w - _b * 2) / _mw;
    var _ys  = (_h - _b * 2) / _mh;

    // Middle, then the four edges, then the four corners
    draw_sprite_part_ext(_spr, 0, _b, _b, _mw, _mh, _x + _b, _y + _b, _xs, _ys, c_white, 1);
    draw_sprite_part_ext(_spr, 0, _b, 0, _mw, _b, _x + _b, _y, _xs, 1, c_white, 1);
    draw_sprite_part_ext(_spr, 0, _b, _sh - _b, _mw, _b, _x + _b, _y + _h - _b, _xs, 1, c_white, 1);
    draw_sprite_part_ext(_spr, 0, 0, _b, _b, _mh, _x, _y + _b, 1, _ys, c_white, 1);
    draw_sprite_part_ext(_spr, 0, _sw - _b, _b, _b, _mh, _x + _w - _b, _y + _b, 1, _ys, c_white, 1);
    draw_sprite_part(_spr, 0, 0, 0, _b, _b, _x, _y);
    draw_sprite_part(_spr, 0, _sw - _b, 0, _b, _b, _x + _w - _b, _y);
    draw_sprite_part(_spr, 0, 0, _sh - _b, _b, _b, _x, _y + _h - _b);
    draw_sprite_part(_spr, 0, _sw - _b, _sh - _b, _b, _b, _x + _w - _b, _y + _h - _b);
}

/// Like ui_button_draw, but with a sharp border (ui_box_draw) and an optional
/// label colour for when it isn't focused (e.g. green ACCEPT, red REMOVE).
function ui_button_draw_ex(_x, _y, _w, _h, _label, _focused, _text_col = c_white) {
    ui_box_draw(_x, _y, _w, _h, _focused);

    draw_set_font(fnt_pixel);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(_focused ? c_yellow : _text_col);
    draw_text(_x + _w / 2, _y + _h / 2, _label);

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
}

/// Cuts text so it fits in _max_w pixels, ending with "." when it had to cut.
function ui_clip_text(_text, _max_w) {
    draw_set_font(fnt_pixel);
    if (string_width(_text) <= _max_w) return _text;
    var _n = string_length(_text);
    while (_n > 1 && string_width(string_copy(_text, 1, _n) + ".") > _max_w) _n--;
    return string_copy(_text, 1, _n) + ".";
}