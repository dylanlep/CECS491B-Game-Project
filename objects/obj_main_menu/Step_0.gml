/// obj_main_menu - Step

// Logged in or out since the buttons were built (e.g. auto-login finished)? Rebuild them.
if (player_logged_in() != logged_in) {
    player_header_init();
    build_buttons();
}

// SCRUM-52: freeze the title screen while the settings panel is open
if (instance_exists(obj_audio_settings)) exit;

// SCRUM-38/39: freeze while the friends screen is open
if (instance_exists(obj_friends_menu)) exit;

// SCRUM-47: freeze while the cheat pop-up is open
if (instance_exists(obj_cheat_popup)) exit;

// Freeze while the settings dropdown is open
if (instance_exists(obj_settings_menu) && obj_settings_menu.is_open) exit;

var _count   = array_length(buttons);
var _clicked = -1;   // which button was activated this frame (-1 = none)

// --- Keyboard: arrow keys move, Enter/Space activates ---
if (keyboard_check_pressed(vk_down)) selected = (selected + 1) mod _count;
if (keyboard_check_pressed(vk_up))   selected = (selected - 1 + _count) mod _count;
if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space)) _clicked = selected;

// --- Mouse: hovering highlights, clicking activates ---
for (var i = 0; i < _count; i++) {
    var _y = btn_y0 + i * (btn_height + btn_spacing);
    if (ui_mouse_over(btn_x, _y, btn_width, btn_height)) {
        selected = i;
        if (mouse_check_button_pressed(mb_left)) _clicked = i;
    }
}

if (_clicked == -1) exit;

// --- Do what the chosen button says ---
switch (buttons[_clicked]) {
    case "START":
        sfx_play(snd_click);   // SCRUM-52
        if (player_logged_in()) {
            room_goto(rm_mode_hub);   // SCRUM-15: change to the Game Mode Hub
        } else {
            room_goto(rm_login);
        }
        break;

    case "SHOP":
        sfx_play(snd_click);
        room_goto(rm_shop);   // SCRUM-29
        break;

    case "FRIENDS":
        sfx_play(snd_click);
        instance_create_depth(0, 0, -10000, obj_friends_menu);   // SCRUM-38/39
        break;

    case "PROFILE":
        sfx_play(snd_click);
        global.profile_return_room = room;   // profile's BACK returns here
        room_goto(rm_profile);
        break;

    case "SETTINGS": // SCRUM-52
        sfx_play(snd_click);
        instance_create_depth(0, 0, -10000, obj_audio_settings);
        break;
}