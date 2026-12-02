/// obj_mode_controller - Begin Step
// While the results screen is up, only its button works.

if (!global.mode_state.finished) exit;

res_hover = ui_mouse_over(res_x, res_y, res_w, res_h);
if ((res_hover && mouse_check_button_pressed(mb_left))
    || keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space)) {
    io_clear();
    sfx_play(snd_click);
    room_goto(rm_mode_hub);
    exit;
}
io_clear();