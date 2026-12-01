if (instance_exists(obj_friends)) exit;

/// obj_block - Step Event

if (!instance_exists(obj_game) || obj_game.account_open) exit;

var mx = device_mouse_x(0);
var my = device_mouse_y(0);

var over_me = (mx >= x && mx <= x + block_width && my >= y && my <= y + block_height);

is_hovered = over_me && obj_game.held_block == noone;
var target_scale = is_hovered ? hover_scale : 1;
display_scale += (target_scale - display_scale) * hover_ease;

if (obj_game.held_block == noone && over_me && device_mouse_check_button_pressed(0, mb_left)) {
    dragging   = true;
    obj_game.held_block = id;
    magnet_draw_x = x;
    magnet_draw_y = y;
    with (obj_game) {
        scr_gameplay_feedback(GameplayFeedback.BlockPickup);
    }
    drag_off_x = mx - x;
    drag_off_y = my - y;
    pickup_x = mx;
    pickup_y = my;
    drag_moved = false;
    click_carry = false;

    if (current_slot != -1) {
        obj_game.slot_occupant[current_slot] = noone;
        current_slot = -1;
    }

    depth = -1000;
}

if (dragging) {
    x = mx - drag_off_x;
    y = my - drag_off_y;

    if (point_distance(pickup_x, pickup_y, mx, my) >= 4) {
        drag_moved = true;
    }

    if (device_mouse_check_button_released(0, mb_left)) {
        // A click without a drag keeps the block attached until the next click.
        if (!click_carry && !drag_moved) {
            click_carry = true;
            exit;
        }

        dragging = false;
        obj_game.held_block = noone;
        depth = 0;

        var snapped = false;
        for (var i = 0; i < obj_game.word_count; i++) {
            var sx = obj_game.slot_x[i];
            var sy = obj_game.slot_y_row[i];
            var sw = obj_game.slot_w[i];
            var over_slot = (mx >= sx && mx <= sx + sw
                           && my >= sy && my <= sy + obj_game.slot_height);

            if (over_slot && obj_game.slot_occupant[i] == noone) {
                x = sx;
                y = sy;
                current_slot = i;
                obj_game.slot_occupant[i] = id;
                snapped = true;
                break;
            }
        }

        if (!snapped) {
            x = home_x;
            y = home_y;
            current_slot = -1;
        }
    }
}
