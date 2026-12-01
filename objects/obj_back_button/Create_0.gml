/// obj_back_button - Create
// Small BACK button (bottom-right) that returns to the level-select map.

btn_label  = "BACK";
btn_width  = ui_button_width(btn_label);
btn_height = 16;
btn_x = room_width  - btn_width  - 4;
btn_y = room_height - btn_height - 4;
hovered = false;
back_confirm_id = -1;