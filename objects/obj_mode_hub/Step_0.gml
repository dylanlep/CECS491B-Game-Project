/// obj_mode_hub - Step

// SCRUM-47: freeze the hub while the cheat pop-up is open
if (instance_exists(obj_cheat_popup)) exit;

// Freeze the hub while the settings dropdown is open
if (instance_exists(obj_settings_menu) && obj_settings_menu.is_open) exit;

// SCRUM-47: demo keys 1-4 (see scr_cheat; turn off with CHEAT_DEMO_KEYS = false)
cheat_demo_keys();

// Esc goes back to the main menu
if (keyboard_check_pressed(vk_escape)) {
    sfx_play(snd_click);
    room_goto(rm_main_menu);
    exit;
}

var _count   = array_length(btn_label);
var _clicked = -1;

// --- Keyboard: arrows move through all buttons, Enter/Space activates ---
if (keyboard_check_pressed(vk_down) || keyboard_check_pressed(vk_right)) selected = (selected + 1) mod _count;
if (keyboard_check_pressed(vk_up)   || keyboard_check_pressed(vk_left))  selected = (selected - 1 + _count) mod _count;
if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space)) _clicked = selected;

// --- Mouse: hover highlights, click activates ---
for (var i = 0; i < _count; i++) {
    if (ui_mouse_over(btn_x[i], btn_y[i], btn_w[i], btn_h)) {
        selected = i;
        if (mouse_check_button_pressed(mb_left)) _clicked = i;
    }
}

if (_clicked == -1) exit;   // nothing chosen this frame
var _label = btn_label[_clicked];

// --- Game modes (SRS Use Case 3: Select Game Mode) ---
if (_clicked < mode_count) {
    global.selected_mode = _label;      // remembered for the lesson to use later
    if (_label == "STORY") {
        room_goto(rm_lesson);
    } else if (_label == "LEADERBOARD") {
		//SCRUM-43
		room_goto(rm_leaderboard);
	} else {
        message_text = _label + " MODE COMING SOON";
    }
    exit;
}

// --- BACK to the main menu ---
if (_label == "BACK") {
    sfx_play(snd_click);
    room_goto(rm_main_menu);
}