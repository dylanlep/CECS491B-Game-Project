//obj_settings_menu - room start

// Only one dropdown, ever (it's persistent; see obj_controller's Create)
if (instance_number(obj_settings_menu) > 1 && id != instance_find(obj_settings_menu, 0)) {
    instance_destroy();
    exit;
}

is_open = false;
menu_level = 0;
pos = 0;
global.menu_focus = "none";

// Only show the dropdown on the mode hub.
// Hidden on the login screen and inside lessons/levels (the pause button covers those).
visible = (room == rm_mode_hub);

// Draw above the menu buttons (the friends menu is -10000, so it still covers this)
depth = -9000;

// Top-right corner. spr_dropdown is 64x64 with the icon at x 19-47, y 16-28,
// so this puts the icon 4 px from the right and top edges.
x = room_width - 52;
y = -12;