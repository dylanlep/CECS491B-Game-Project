/// obj_game - Draw Event

draw_set_font(scr_ui_font());

// MINIMAP THEMES: Python green, C pink, C++ purple.
if (room == rm_minimap_levelselect) {
    var map_colors = [make_color_rgb(30, 68, 46), make_color_rgb(85, 40, 65), make_color_rgb(55, 40, 85)];
    draw_clear(map_colors[current_lesson]);
}

if (account_open) {
    draw_set_color(c_black);
    draw_rectangle(0, 0, room_width, room_height, false);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_white);
    draw_text(room_width/2, 40, "EDIT ACCOUNT");
    draw_set_halign(fa_left);
    draw_text(12, 68, "NEW EMAIL");
    draw_sprite_stretched(account_active_field == 1 ? spr_ui_box_focus : spr_ui_box, 0, 82, 64, 162, 24);
    draw_text(86, 76, account_email_input == "" ? "EMAIL" : account_email_input);
    draw_text(12, 106, "NEW PASS");
    draw_sprite_stretched(account_active_field == 2 ? spr_ui_box_focus : spr_ui_box, 0, 82, 102, 162, 24);
    var _masked_account_password = string_repeat("*", string_length(account_password_input));
    draw_text(86, 114, account_password_input == "" ? "PASSWORD" : _masked_account_password);
    draw_set_halign(fa_center);
    draw_sprite_stretched(spr_ui_box, 0, room_width/2 - 36, 150, 72, 20);
    draw_set_color(c_black);
    draw_text(room_width/2, 160, account_busy ? "SAVING" : "SAVE");
    draw_set_color(c_aqua);
    draw_text(room_width/2, 188, "BACK");
    if (account_message != "") {
        draw_set_color(c_yellow);
        draw_text_ext(room_width/2, 212, account_message, -1, room_width - 16);
    }
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
    exit;
}

draw_set_halign(fa_left);
draw_set_valign(fa_middle);
draw_set_color(c_white);
draw_sprite_stretched(spr_ui_box, 0, 4, 22, 44, 14);
draw_set_color(c_black);
draw_text(26, 29, "ACC");

// XP / score display — own alignment, drawn first
draw_set_halign(room == rm_lesson ? fa_left : fa_right);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_text(room == rm_lesson ? 4 : room_width - 4, room == rm_minimap_levelselect ? 60 : 4,
    "XP: " + string(language_scores[current_lesson]));

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// LEVEL NAVIGATION: red Back button in the bottom-left corner.
if (room == rm_lesson) {
    draw_set_color(c_red);
    draw_rectangle(back_button_x, back_button_y,
        back_button_x + back_button_width, back_button_y + back_button_height, false);
    draw_set_color(c_white);
    draw_text(back_button_x + back_button_width / 2,
        back_button_y + back_button_height / 2, "BACK");
}

// Language tabs
var show_language_tabs = room == rm_minimap_levelselect;
for (var i = 0; show_language_tabs && i < lesson_count; i++) {
    var bx1 = lang_button_x[i];
    var by1 = lang_button_y;
    var bx2 = bx1 + lang_button_width;
    var by2 = by1 + lang_button_height;

    draw_set_color(i == current_lesson ? c_yellow : c_black);
    draw_rectangle(bx1, by1, bx2, by2, false);
    draw_set_color(c_white);
    draw_rectangle(bx1 + 1, by1 + 1, bx2 - 1, by2 - 1, false);
    draw_set_color(c_black);
    draw_text((bx1 + bx2) / 2, (by1 + by2) / 2, lesson_names[i]);
}




if (room == rm_minimap_levelselect) {
    draw_set_color(c_white);
    draw_text(room_width / 2, 38, string_upper(lesson_names[current_lesson]));
    draw_text(room_width / 2, 66, "LEVEL " + string(map_selected + 1));
    draw_text(room_width / 2, 220, "CLICK SELECTED / ENTER TO PLAY");
    draw_text(room_width / 2, 234, global.map_output);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    exit;
}

// ---------- Level title, hint and fixed code text for every language ----------
if (hint_text != "") {
    draw_set_halign(fa_center);
    draw_set_valign(fa_top);
    draw_set_color(c_yellow);
    // Keep the title between the Account button and top-right language logo.
    var title_text = "LEVEL " + string(current_level + 1) + ": " + level_title;
    var title_scale = min(1, 152 / string_width(title_text));
    draw_text_transformed(room_width / 2, slot_area_y_start - 2,
        title_text, title_scale, title_scale, 0);
    draw_set_color(c_ltgray);
    draw_text_ext(room_width / 2, slot_area_y_start + 9, hint_text, -1, room_width - 20);
}

draw_set_halign(fa_left);
draw_set_valign(fa_middle);
draw_set_color(c_white);
for (var f = 0; f < fixed_n; f++) {
    draw_text_transformed(fixed_x[f], fixed_y[f], fixed_text[f],
        code_text_scale, code_text_scale, 0);
}

// restore what the rest of this event assumes
draw_set_halign(fa_center);
draw_set_valign(fa_middle);






// ANSWER AREA: one full-width underline per row, independent of answer lengths.
draw_set_color(c_black);
for (var i = 0; i < word_count; i++) {
    if (i == 0 || slot_y_row[i] != slot_y_row[i - 1]) {
        var underline_y = slot_y_row[i] + slot_height;
        draw_line(side_margin, underline_y, room_width - side_margin, underline_y);
    }
}

// Check button
draw_set_color(c_black);
draw_rectangle(check_btn_x1, check_btn_y1, check_btn_x2, check_btn_y2, false);
draw_set_color(c_white);
draw_rectangle(check_btn_x1 + 1, check_btn_y1 + 1, check_btn_x2 - 1, check_btn_y2 - 1, false);
draw_set_color(c_black);
draw_text((check_btn_x1 + check_btn_x2) / 2, (check_btn_y1 + check_btn_y2) / 2, "CHECK");

// Feedback
if (feedback_text != "") {
    draw_set_color(c_red);
    draw_text(room_width/2, feedback_y, feedback_text);
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
