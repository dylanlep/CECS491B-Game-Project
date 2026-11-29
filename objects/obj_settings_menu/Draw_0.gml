//obj_settings_menu - draw
// Hamburger icon + dropdown panel. Where the panel sits (panel_x, panel_y,
// panel_h) is worked out at the end of Step, so the mouse checks match.

// Icon: yellow when hovered or open
draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, 0, (is_open || hover_icon) ? c_yellow : c_white, 1);

if (!is_open) exit;

draw_set_font(fnt_pixel);

// Shadow + panel
draw_set_alpha(0.45);
draw_set_color(c_black);
draw_rectangle(panel_x + 3, panel_y + 3, panel_x + panel_w + 2, panel_y + panel_h + 2, false);
draw_set_alpha(1);
ui_box_draw(panel_x, panel_y, panel_w, panel_h);

// Title bar
draw_set_font(fnt_pixel);
draw_set_halign(fa_left);
draw_set_valign(fa_middle);
draw_set_color(c_aqua);
draw_text(panel_x + pad + 6, panel_y + head_h / 2 + 2, page_title[menu_level]);
draw_set_color(col_line);
draw_rectangle(panel_x + pad, panel_y + head_h + 1, panel_x + panel_w - pad - 1, panel_y + head_h + 1, false);

// Rows
var _lx    = panel_x + pad;
var _rw    = panel_w - pad * 2;
var _right = _lx + _rw - 6;          // right edge for values, arrows and boxes
var _lang  = (global.current_lesson_language == "None") ? "NONE" : string_upper(global.current_lesson_language);

for (var i = 0; i < op_length; i++) {
    var _ry   = row_y(i) + 1;
    var _cy   = _ry + row_h / 2;
    var _sel  = (i == pos);
    var _raw  = option[menu_level, i];
    var _back = (_raw == "Back" || _raw == "Close Menu");

    // Highlight the selected row
    if (_sel) {
        draw_set_color(col_row_hi);
        draw_rectangle(_lx, _ry, _lx + _rw - 1, _ry + row_h - 2, false);
        draw_set_color(c_yellow);
        draw_rectangle(_lx, _ry, _lx + 1, _ry + row_h - 2, false);
    }

    draw_set_halign(fa_left);
    draw_set_color(_sel ? c_yellow : (_back ? col_dim : c_white));
    draw_text(_lx + 6, _cy, row_text(menu_level, i));

    // What goes on the right of the row
    var _value = "";     // current setting, e.g. "EASY"
    var _arrow = false;  // opens another page
    var _check = -1;     // checkbox: 0 / 1
    var _radio = -1;     // pick one: 0 / 1
    switch (menu_level) {
        case 0:
            if (i == 0) { _value = _lang; _arrow = true; }
            if (i == 1) { _value = string_upper(current_difficulty); _arrow = true; }
            break;
        case 1:
            if (i == 0) { _value = string(langs_on()) + "/3"; _arrow = true; }
            if (i == 1) { _value = _lang; _arrow = true; }
            break;
        case 2: if (!_back) _check = option_selected[1, i] ? 1 : 0; break;
        case 3: if (!_back) _radio = (_raw == global.current_lesson_language) ? 1 : 0; break;
        case 4: if (!_back) _radio = (_raw == current_difficulty) ? 1 : 0; break;
    }

    var _box_col = _sel ? c_yellow : c_white;
    if (_arrow) {
        draw_set_halign(fa_right);
        draw_set_color(_sel ? c_yellow : col_dim);
        draw_text(_right + 1, _cy, ">");
        draw_set_color((_value == "NONE") ? col_dim : c_lime);
        draw_text(_right - 12, _cy, _value);
    }
    if (_check != -1) {
        var _bx = _right - 7, _by = _cy - 4;
        draw_set_color(_box_col);
        draw_rectangle(_bx, _by, _bx + 7, _by + 7, true);
        if (_check) {
            draw_set_color(c_lime);
            draw_rectangle(_bx + 2, _by + 2, _bx + 5, _by + 5, false);
        }
    }
    if (_radio != -1) {
        var _rx = _right - 4, _rcy = _cy;
        draw_set_color(_box_col);
        draw_circle(_rx, _rcy, 4, true);
        if (_radio) {
            draw_set_color(c_lime);
            draw_circle(_rx, _rcy, 2, false);
        }
    }
}

// Footer: warning, or the key hint
var _fy = panel_y + panel_h - foot_h / 2 - 1;
draw_set_color(col_line);
draw_rectangle(panel_x + pad, _fy - 7, panel_x + panel_w - pad - 1, _fy - 7, false);
draw_set_halign(fa_center);
if (notice_timer > 0) {
    draw_set_color(col_warn);
    draw_text(panel_x + panel_w / 2, _fy, notice);
} else {
    draw_set_color(col_hint);
    draw_text(panel_x + panel_w / 2, _fy, (menu_level == 0) ? "ESC: CLOSE" : "ESC: BACK");
}

// Reset so other objects aren't affected
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_alpha(1);