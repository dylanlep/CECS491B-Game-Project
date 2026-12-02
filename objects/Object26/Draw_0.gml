/// obj_mode_controller - Draw

if (!instance_exists(obj_game)) exit;
var s = global.mode_state;
var g = instance_find(obj_game, 0);

draw_set_font(scr_ui_font());
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// --- Results screen ---
if (s.finished) {
    draw_set_color(c_black);
    draw_rectangle(0, 0, room_width, room_height, false);
    draw_set_color(c_yellow);
    draw_text_transformed(room_width / 2, 60, s.result_title, 2, 2, 0);
    draw_set_color(c_white);
    draw_text_ext(room_width / 2, 120, s.result_text, 14, room_width - 32);
    ui_button_draw(res_x, res_y, res_w, res_h, res_label, res_hover);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
    exit;
}

// --- HUD (hidden while another screen covers the lesson) ---
if (g.level_complete_open || g.pause_open || g.pause_settings_active || g.account_open) {
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    exit;
}

var _fps = game_get_speed(gamespeed_fps);
var _t   = "";
switch (s.mode) {
    case "PRACTICE":
        _t = "PRACTICE   SOLVED: " + string(s.solved);
        break;
    case "CHALLENGE":
        var _sec = ceil(s.time_left / _fps);
        _t = "CHALLENGE   " + string(_sec div 60) + ":"
           + string_replace(string_format(_sec mod 60, 2, 0), " ", "0")
           + "   SOLVED: " + string(s.solved);
        break;
    case "QUIZ":
        _t = "QUIZ   Q " + string(s.total) + "/" + string(s.quiz_count) + "   SCORE: " + string(s.points);
        break;
    case "BOSS":
        _t = "BOSS BATTLE   LIVES: " + string(s.hearts);
        break;
}
var _scale = min(1, 150 / max(1, string_width(_t)));
draw_set_color((s.mode == "CHALLENGE" && s.time_left < 10 * _fps) ? c_red : c_yellow);
draw_text_transformed(room_width / 2, 9, _t, _scale, _scale, 0);

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);