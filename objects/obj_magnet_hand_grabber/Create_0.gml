// GAMEPLAY MAGNET: x is the hand center, y is its lower attachment edge.
// Visual offsets only. Block hit tests and slot snapping still use the pointer.
depth = -1100;
lift_height = 24;
pickup_ease = 24;
touch_mode = os_type == os_android || os_type == os_ios;
pointer_x = room_width / 2;
pointer_y = room_height / 2;
if (!touch_mode) {
    pointer_x = device_mouse_x(0);
    pointer_y = device_mouse_y(0);
}
x = pointer_x;
y = max(sprite_get_height(spr_magnet_hand), pointer_y - lift_height);

// ARM ART SETTINGS: repeat the straight top section of the placeholder sprite.
// Use the full sprite height here once the arm art is a seamless straight shaft.
arm_tile_height = min(8, sprite_get_height(spr_magnet_arm));
