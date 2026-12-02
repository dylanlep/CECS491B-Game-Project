/// obj_mode_controller - Create
// Runs PRACTICE / CHALLENGE / QUIZ / BOSS on top of the Story lesson (see scr_game_modes).

last_mistakes = 0;

res_label = "BACK TO MODES";
res_w     = ui_button_width(res_label);
res_h     = 16;
res_x     = (room_width - res_w) / 2;
res_y     = 190;
res_hover = false;