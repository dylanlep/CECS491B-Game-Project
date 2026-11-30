/// obj_logout_button - Draw

draw_set_font(fnt_pixel);

// Button: same box sprite as the rest of the UI (yellow box + text when hovered)
draw_sprite_stretched(hovered ? spr_ui_box_focus : spr_ui_box, 0, btn_x1, btn_y1, btn_width, btn_height); 

draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(is_logging_out ? c_gray : (hovered ? c_yellow : c_white));
draw_text((btn_x1 + btn_x2) / 2, (btn_y1 + btn_y2) / 2, "LOGOUT");

// Reset so other objects aren't affected
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);