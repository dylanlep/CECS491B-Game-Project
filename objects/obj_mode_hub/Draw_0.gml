/// obj_mode_hub - Draw

// Name / level / coins, top-left
player_header_draw();

// Title
draw_set_font(fnt_pixel);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_aqua);
draw_text(room_width / 2, 40, title_text);

// All buttons
for (var i = 0; i < array_length(btn_label); i++) {
    var _text = (btn_label[i] == "BACK") ? "< BACK" : btn_label[i];
    ui_button_draw(btn_x[i], btn_y[i], btn_w[i], btn_h, _text, i == selected);
}

// Message under the modes
if (message_text != "") {
    draw_set_font(fnt_pixel);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_yellow);
    draw_text(room_width / 2, 188, message_text);
} else if (global.progress_error != "") {
    draw_set_font(fnt_pixel);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_red);
    draw_text(room_width / 2, 188, global.progress_error);
}

// SCRUM-47: demo key hint line
cheat_demo_draw();

// Reset so other objects aren't affected
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);