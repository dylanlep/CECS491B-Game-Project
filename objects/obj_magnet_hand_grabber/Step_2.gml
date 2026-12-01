// END STEP: follow input and update held-block visuals after all pickup/drop logic.
if (!instance_exists(obj_game) || obj_game.account_open || obj_game.level_complete_open
    || obj_game.pause_open || obj_game.pause_settings_active || instance_exists(obj_concept_card)) exit;

// A desktop mouse follows continuously. A phone hand snaps only on a new tap.
if (!touch_mode || device_mouse_check_button_pressed(0, mb_left)) {
    pointer_x = device_mouse_x(0);
    pointer_y = device_mouse_y(0);
}
x = pointer_x;
y = max(sprite_get_height(spr_magnet_hand), pointer_y - lift_height);

var held = obj_game.held_block;
if (instance_exists(held)) {
    var amount = 1 - exp(-pickup_ease * min(delta_time / 1000000, 0.1));
    held.magnet_draw_x = lerp(held.magnet_draw_x, x - held.block_width / 2, amount);
    held.magnet_draw_y = lerp(held.magnet_draw_y, y - 2, amount);
}
