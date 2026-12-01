/// obj_game - Draw Event

draw_set_font(scr_ui_font());

// ---------- Level-select map ----------
if (room == rm_minimap_levelselect) {
    // MINIMAP THEMES: Python green, C pink, C++ purple.
    var map_colors = [make_color_rgb(30, 68, 46), make_color_rgb(85, 40, 65), make_color_rgb(55, 40, 85)];
    draw_clear(map_colors[current_lesson]);

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    // Language tabs
    for (var i = 0; i < lesson_count; i++) {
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

    draw_set_color(c_white);
    draw_text(room_width / 2, 38, string_upper(lesson_names[current_lesson]));
    draw_text(room_width / 2, 52, "XP: " + string(language_scores[current_lesson]));
    draw_text(room_width / 2, 66, "LEVEL " + string(map_selected + 1));
    draw_text(room_width / 2, 220, "CLICK SELECTED / ENTER TO PLAY");
    draw_text(room_width / 2, 234, global.map_output);

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    exit;
}

if (level_complete_open) {
    draw_set_color(c_black);
    draw_rectangle(0, 0, room_width, room_height, false);

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    draw_set_color(c_yellow);
    draw_text_transformed(room_width/2, 16, "LEVEL COMPLETE!", 1.5, 1.5, 0);

    draw_set_color(c_aqua);
    draw_text(room_width/2, 32, string_upper(lc_lang) + " - LEVEL " + string(lc_level + 1));

    // ---------- Program output: what the player's finished code prints ----------
    var _out_lines = (lc_output == "") ? ["(no output)"] : string_split(lc_output, "\n");
    var _box_x1 = 16;
    var _box_x2 = room_width - 16;
    var _box_y1 = 42;
    var _box_y2 = _box_y1 + 16 + array_length(_out_lines) * 10 + 4;

    draw_set_color(c_dkgray);
    draw_rectangle(_box_x1, _box_y1, _box_x2, _box_y2, true);

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_ltgray);
    draw_text(_box_x1 + 6, _box_y1 + 4, "> OUTPUT");
    draw_set_color(c_lime);
    for (var i = 0; i < array_length(_out_lines); i++) {
        var _s = min(1, (_box_x2 - _box_x1 - 20) / max(1, string_width(_out_lines[i])));
        draw_text_transformed(_box_x1 + 12, _box_y1 + 16 + i * 10, _out_lines[i], _s, _s, 0);
    }

    // ---------- Stats, one row every 12 px below the output box ----------
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    var _row = _box_y2 + 10;

    draw_set_color(lc_mistakes == 0 ? c_lime : c_white);
    draw_text(room_width/2, _row, lc_mistakes == 0 ? "PERFECT! NO MISTAKES" : "MISTAKES: " + string(lc_mistakes));
    _row += 12;

    // Hints + time on one line
    var _secs     = floor(lc_time);
    var _time_str = string(_secs div 60) + ":" + (((_secs mod 60) < 10) ? "0" : "") + string(_secs mod 60);
    draw_set_color(lc_hints == 0 ? c_lime : c_aqua);
    draw_text(room_width/2, _row, "HINTS: " + string(lc_hints) + "   TIME: " + _time_str);
    _row += 12;

    // Earned this level
    draw_set_color(c_lime);
    draw_text(room_width/2, _row, "XP EARNED: +" + string(lc_xp));
    _row += 12;
    draw_set_color(c_yellow);
    draw_text(room_width/2, _row, "COINS EARNED: +" + string(lc_coins));
    _row += 16;

    // Totals
    draw_set_color(c_white);
    draw_text(room_width/2, _row, "TOTAL " + lc_lang + " XP: " + string(language_scores[current_lesson]));
    _row += 12;
    draw_text(room_width/2, _row, "TOTAL COINS: " + string(global.coins));
    _row += 12;

    draw_set_color(c_orange);
    draw_text(room_width/2, _row, "DAY STREAK: " + string(global.user_streak));

    for (var i = 0; i < 2; i++) {
        ui_button_draw(lc_btn_x[i], lc_btn_y, lc_btn_w[i], lc_btn_h, lc_btn_label[i], lc_hover == i);
    }

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
    exit;
}

if (pause_settings_active) {
    // Plain backdrop; obj_audio_settings draws its own panel on top
    draw_set_color(c_black);
    draw_rectangle(0, 0, room_width, room_height, false);
    draw_set_color(c_white);
    exit;
}

if (pause_open) {
    draw_set_color(c_black);
    draw_rectangle(0, 0, room_width, room_height, false);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_aqua);
    draw_text_transformed(room_width/2, 44, "PAUSED", 2, 2, 0);

    for (var i = 0; i < array_length(pause_labels); i++) {
        ui_button_draw(pause_btn_x, pause_btn_y0 + i * (pause_btn_h + pause_btn_gap),
                       pause_btn_w, pause_btn_h, pause_labels[i], i == pause_selected);
    }

    if (pause_message != "") {
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_set_color(c_red);
        draw_text(room_width/2, 190, pause_message);
    }
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
    exit;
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

// ---------- Pause button, top-left ----------
var _pause_hover = ui_mouse_over(pause_open_x, pause_open_y, pause_open_w, pause_open_h);
draw_sprite_ext(spr_pause, 0, pause_open_x, pause_open_y,
                1, 1, 0, _pause_hover ? c_yellow : c_white, 1);

// ---------- XP / coins: one line in the bottom-left ----------
var _stats = "XP " + string(language_scores[current_lesson]);
if (variable_global_exists("coins")) _stats += "  COINS " + string(global.coins);
draw_set_halign(fa_left);
draw_set_valign(fa_middle);
draw_set_color(c_yellow);
draw_text(6, room_height - 12, _stats);

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// ---------- Level title, hint and fixed code text ----------
// (Language tabs are on the map now; the title sits between the pause button and the logo.)
if (goal_text != "") {
    draw_set_halign(fa_center);
    draw_set_valign(fa_top);
    draw_set_color(c_yellow);
    var title_text  = "LEVEL " + string(current_level + 1) + ": " + level_title + " (?)";   // click to see the concept again
    var title_scale = min(1, 176 / string_width(title_text));   // fits between the pause button and the logo
    draw_text_transformed(room_width / 2, slot_area_y_start - 2, title_text, title_scale, title_scale, 0);
    draw_set_color(c_ltgray);
    draw_text_ext(room_width / 2, slot_area_y_start + 9, goal_text, -1, room_width - 20);
}

draw_set_halign(fa_left);
draw_set_valign(fa_middle);
draw_set_color(c_white);
for (var f = 0; f < fixed_n; f++) {
    draw_text_transformed(fixed_x[f], fixed_y[f], fixed_text[f],
        code_text_scale, code_text_scale, 0);
}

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

// Hint button
draw_set_color(c_black);
draw_rectangle(hint_btn_x1, hint_btn_y1, hint_btn_x2, hint_btn_y2, false);
draw_set_color(c_white);
draw_rectangle(hint_btn_x1 + 1, hint_btn_y1 + 1, hint_btn_x2 - 1, hint_btn_y2 - 1, false);
draw_set_color(c_black);
draw_text((hint_btn_x1 + hint_btn_x2) / 2, (hint_btn_y1 + hint_btn_y2) / 2, "HINT");

// Check button
draw_set_color(c_black);
draw_rectangle(check_btn_x1, check_btn_y1, check_btn_x2, check_btn_y2, false);
draw_set_color(c_white);
draw_rectangle(check_btn_x1 + 1, check_btn_y1 + 1, check_btn_x2 - 1, check_btn_y2 - 1, false);
draw_set_color(c_black);
draw_text((check_btn_x1 + check_btn_x2) / 2, (check_btn_y1 + check_btn_y2) / 2, "CHECK");

// Feedback
if (feedback_text != "") {
    draw_set_color(feedback_is_hint ? c_aqua : c_red);
    draw_text_ext(room_width/2, feedback_y, feedback_text, -1, room_width - 12);
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
