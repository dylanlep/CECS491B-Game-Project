if (!instance_exists(obj_game) || obj_game.account_open) exit;
var game = obj_game;
var target_x = game.map_start_x + (game.map_selected mod game.map_columns) * game.map_spacing_x;
var target_y = game.map_start_y + (game.map_selected div game.map_columns) * game.map_spacing_y - 32;
var move_amount = 1 - exp(-18 * min(delta_time / 1000000, 0.1));
x = lerp(x, target_x, move_amount);
y = lerp(y, target_y, move_amount);
if (point_distance(x, y, target_x, target_y) < 0.5) {
    x = target_x;
    y = target_y;
}
