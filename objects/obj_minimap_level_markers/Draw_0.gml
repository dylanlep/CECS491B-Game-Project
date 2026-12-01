if (!instance_exists(obj_game) || obj_game.account_open) exit;
// Completed levels use a medium-grey marker.
image_blend = global.world_progress[obj_game.current_lesson].completed[level_index]
    ? make_color_rgb(160, 160, 160) : c_white;
draw_self();
draw_set_font(scr_ui_font());
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_black);
draw_text(x + 16, y + 16, string(level_index + 1));
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
