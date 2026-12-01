if (!instance_exists(obj_game) || obj_game.account_open || obj_game.level_complete_open
    || obj_game.pause_open || obj_game.pause_settings_active || instance_exists(obj_concept_card)) exit;

var hand_width = sprite_get_width(spr_magnet_hand);
var hand_height = sprite_get_height(spr_magnet_hand);
var hand_top = y - hand_height;
var arm_width = sprite_get_width(spr_magnet_arm);

// Tile from the ceiling to the stalk at the top of the hand.
var arm_bottom = hand_top + arm_tile_height;
for (var tile_y = 0; tile_y < arm_bottom; tile_y += arm_tile_height) {
    var tile_height = min(arm_tile_height, arm_bottom - tile_y);
    draw_sprite_part(spr_magnet_arm, 0, 0, 0, arm_width, tile_height,
        x - arm_width / 2, tile_y);
}
draw_sprite(spr_magnet_hand, 0,
    x - hand_width / 2 + sprite_get_xoffset(spr_magnet_hand),
    hand_top + sprite_get_yoffset(spr_magnet_hand));
