/// obj_audio_settings - Draw

// Dim the screen behind the panel
draw_set_alpha(0.8);
draw_set_color(c_black);
draw_rectangle(0, 0, room_width, room_height, false);
draw_set_alpha(1);

// Panel + title
ui_box_draw(px, py, pw, ph);
draw_set_font(fnt_pixel);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_aqua);
draw_text(px + pw / 2, title_y, "SETTINGS");

// "AUDIO" section heading with a line after it
draw_set_halign(fa_left);
draw_set_color(col_dim);
draw_text(row_x + 2, section_y, "AUDIO");
draw_set_color(col_line);
draw_rectangle(row_x + 6 + string_width("AUDIO"), section_y, row_x + row_w - 1, section_y, false);

// Rows
for (var r = 0; r < 3; r++) {
    var _y   = row_y[r];
    var _cy  = _y + row_h / 2;
    var _sel = (row == r);
    var _hov = (string_pos(string(r), hover) > 0 && r < 2) || (r == 2 && hover == "mute");

    // Row background, yellow edge on the selected row
    draw_set_color((_sel || _hov) ? col_row_hi : col_row);
    draw_rectangle(row_x, _y, row_x + row_w - 1, _y + row_h - 1, false);
    if (_sel) {
        draw_set_color(c_yellow);
        draw_rectangle(row_x, _y, row_x + 1, _y + row_h - 1, false);
    }

    draw_set_font(fnt_pixel);
    draw_set_halign(fa_left);
    draw_set_valign(fa_middle);
    draw_set_color(_sel ? c_yellow : c_white);
    draw_text(label_x, _cy + 1, row_label[r]);

    if (r < 2) {
        // - [bar] +  value
        var _v = (r == 0) ? global.audio_music : global.audio_sfx;
        ui_button_draw_ex(minus_x, _y + btn_dy, btn_s, btn_s, "-", hover == "minus" + string(r));
        ui_button_draw_ex(plus_x,  _y + btn_dy, btn_s, btn_s, "+", hover == "plus"  + string(r));

        // Segmented bar: one block per 10%, grey when everything is muted
        var _on_col = global.audio_muted ? c_gray : c_lime;
        var _lit    = round(_v * bar_segs);
        var _by     = _cy - bar_h / 2;
        for (var s = 0; s < bar_segs; s++) {
            var _sx = bar_x + s * seg_w;
            draw_set_color((s < _lit) ? _on_col : col_off);
            draw_rectangle(_sx, _by, _sx + seg_w - 2, _by + bar_h - 1, false);
        }
        // Thin outline on the bar under the mouse / being dragged
        if (hover == "bar" + string(r) || dragging == r) {
            draw_set_color(c_yellow);
            draw_rectangle(bar_x - 2, _by - 2, bar_x + bar_w, _by + bar_h + 1, true);
        }

        draw_set_font(fnt_pixel);
        draw_set_halign(fa_right);
        draw_set_valign(fa_middle);
        draw_set_color(global.audio_muted ? col_dim : c_white);
        draw_text(value_x, _cy + 1, global.audio_muted ? "OFF" : string(round(_v * 100)) + "%");
    } else {
        // MUTE switch: knob on the right + green = muted
        var _m  = global.audio_muted;
        var _sy = _cy - sw_h / 2;
        draw_set_color(_m ? make_color_rgb(40, 150, 60) : col_off);
        draw_rectangle(sw_x, _sy, sw_x + sw_w - 1, _sy + sw_h - 1, false);
        draw_set_color(_sel ? c_yellow : col_line);
        draw_rectangle(sw_x, _sy, sw_x + sw_w - 1, _sy + sw_h - 1, true);
        var _kx = _m ? sw_x + sw_w - 11 : sw_x + 1;
        draw_set_color(c_white);
        draw_rectangle(_kx + 1, _sy + 2, _kx + 8, _sy + sw_h - 3, false);

        draw_set_halign(fa_right);
        draw_set_color(_m ? c_lime : col_dim);
        draw_text(sw_x - 6, _cy + 1, _m ? "ON" : "OFF");
    }
}

// Key hint + BACK
draw_set_font(fnt_pixel);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(col_hint);
draw_text(px + pw / 2, back_y - 14, "ARROWS: CHANGE   ESC: BACK");
ui_button_draw_ex(back_x, back_y, back_w, back_h, back_label, hover == "back" || row == 3);

// Reset so other objects aren't affected
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_alpha(1);