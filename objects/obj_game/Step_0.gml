/// obj_game - Step Event

scr_update_gameplay_shake();

// ---------- Level-select map (rm_minimap_levelselect) ----------
// The map has no pause / hint / check UI, so it runs its own small loop and exits.
if (room == rm_minimap_levelselect) {
    // ESC goes back to the Game Mode Hub
    if (keyboard_check_pressed(vk_escape)) {
        room_goto(rm_mode_hub);
        exit;
    }

    if (mouse_check_button_pressed(mb_left)) {
        // Language tabs: switch language and reload the map for it
        for (var i = 0; i < lesson_count; i++) {
            var bx1 = lang_button_x[i];
            var by1 = lang_button_y;
            var bx2 = bx1 + lang_button_width;
            var by2 = by1 + lang_button_height;
            if (mouse_x >= bx1 && mouse_x <= bx2 && mouse_y >= by1 && mouse_y <= by2) {
                global.selected_language       = i;
                global.selected_level          = 0;
                global.current_lesson_language = lesson_names[i]; // keep the settings menu in sync
                global.map_output              = "";
                room_restart();
                exit;
            }
        }
    }

    // MINIMAP CONTROLS: first click selects, second click or Enter starts the level.
    var level_count = array_length(global.world_levels[current_lesson]);
    var move_x = keyboard_check_pressed(vk_right) + keyboard_check_pressed(ord("D"))
        - keyboard_check_pressed(vk_left) - keyboard_check_pressed(ord("A"));
    var move_y = keyboard_check_pressed(vk_down) + keyboard_check_pressed(ord("S"))
        - keyboard_check_pressed(vk_up) - keyboard_check_pressed(ord("W"));
    map_selected = clamp(map_selected + sign(move_x) + sign(move_y) * map_columns, 0, level_count - 1);
    var start_level = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space);
    if (mouse_check_button_pressed(mb_left)) {
        for (var i = 0; i < level_count; i++) {
            var marker_x = map_start_x + (i mod map_columns) * map_spacing_x;
            var marker_y = map_start_y + (i div map_columns) * map_spacing_y;
            if (point_in_rectangle(mouse_x, mouse_y, marker_x, marker_y,
                marker_x + map_marker_size, marker_y + map_marker_size)) {
                start_level = map_selected == i;
                map_selected = i;
                break;
            }
        }
    }
    global.selected_level = map_selected;
    if (start_level) room_goto(rm_lesson);
    exit;
}

// ---------- Audio settings opened from pause ----------
// obj_audio_settings handles (and clears) all input itself; when it closes, go back to pause.
if (pause_settings_active) {
    if (!instance_exists(obj_audio_settings)) {
        pause_settings_active = false;
        pause_open     = true;
        pause_selected = 1;
    }
    exit;
}

// ---------- Level Complete screen ----------
if (level_complete_open) {
    lc_hover = -1;
    for (var i = 0; i < 2; i++) {
        if (ui_mouse_over(lc_btn_x[i], lc_btn_y, lc_btn_w[i], lc_btn_h)) lc_hover = i;
    }

    var _go_next = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space)
                || (mouse_check_button_pressed(mb_left) && lc_hover == 0);
    var _go_menu = mouse_check_button_pressed(mb_left) && lc_hover == 1;

    if (_go_next) {
        // Back to the map, on the level just finished (marker now shows as complete)
        level_complete_open = false;
		        // GAME MODES: practice goes on to another random level instead of the map
        if (mode_is_active()) { mode_after_solve(); exit; }
        global.selected_language = current_lesson;
        global.selected_level    = current_level;
        room_goto(rm_minimap_levelselect);
    } else if (_go_menu) {
        room_goto(rm_mode_hub);
    }
    exit;
}

// ---------- Pause menu ----------
if (pause_open) {
    pause_hover = -1;
    var _pn = array_length(pause_labels);
    for (var i = 0; i < _pn; i++) {
        if (ui_mouse_over(pause_btn_x, pause_btn_y0 + i * (pause_btn_h + pause_btn_gap), pause_btn_w, pause_btn_h)) {
            pause_hover = i;
            pause_selected = i;
        }
    }
    if (keyboard_check_pressed(vk_down)) pause_selected = (pause_selected + 1) mod _pn;
    if (keyboard_check_pressed(vk_up))   pause_selected = (pause_selected - 1 + _pn) mod _pn;

    var _act = -1;
    if (keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space)) _act = pause_selected;
    if (mouse_check_button_pressed(mb_left) && pause_hover != -1) _act = pause_hover;
    if (keyboard_check_pressed(vk_escape)) _act = 0;

    switch (_act) {
        case 0: // RESUME
            pause_open = false;
            pause_message = "";
            break;
        case 1: // SETTINGS -> same audio panel as the title screen
            sfx_play(snd_click);
            instance_create_depth(0, 0, -10000, obj_audio_settings);
            pause_open = false;
            pause_settings_active = true;
            pause_message = "";
            break;
        case 2: // QUIT -> back to the level-select map on the same language and level
		    if (mode_is_active()) { room_goto(rm_mode_hub); break; }   // GAME MODES: back to the mode list
            global.selected_language = current_lesson;
            global.selected_level    = current_level;
            global.map_output        = "";
            room_goto(rm_minimap_levelselect);
            break;
    }
    exit;
}

if (account_open) {
    if (mouse_check_button_pressed(mb_left)) {
        var over_email = mouse_x >= 38 && mouse_x <= room_width - 12
            && mouse_y >= 70 && mouse_y <= 92;
        var over_password = mouse_x >= 38 && mouse_x <= room_width - 12
            && mouse_y >= 108 && mouse_y <= 130;
        var over_save = mouse_x >= room_width/2 - 36 && mouse_x <= room_width/2 + 36
            && mouse_y >= 150 && mouse_y <= 170;
        var over_back = mouse_x >= room_width/2 - 30 && mouse_x <= room_width/2 + 30
            && mouse_y >= 178 && mouse_y <= 198;

        if (over_email) {
            account_active_field = 1;
            keyboard_string = account_email_input;
        } else if (over_password) {
            account_active_field = 2;
            keyboard_string = account_password_input;
        } else if (over_save) {
            var _new_email = string_trim(account_email_input);

            if (account_busy) {
                account_message = "Saving account changes...";
            } else if (_new_email == "" && account_password_input == "") {
                account_message = "Enter a new email or password.";
            } else if (_new_email != "" && string_pos(" ", _new_email) > 0) {
                account_message = "Email cannot contain spaces.";
            } else if (_new_email != "" && (string_pos("@", _new_email) <= 1
                || string_last_pos(".", _new_email) <= string_pos("@", _new_email) + 1
                || string_last_pos(".", _new_email) == string_length(_new_email))) {
                account_message = "Enter a valid email address.";
            } else if (account_password_input != "" && string_length(account_password_input) < 8) {
                account_message = "Password must be at least 8 characters.";
            } else {
                var _pw_has_number = false;
                var _pw_has_special = false;
                var _special_chars = "!@#$%^&*()_+-=[]{}|;:'\",.<>/?\\~`";

                for (var _p = 1; _p <= string_length(account_password_input); _p++) {
                    var _char = string_char_at(account_password_input, _p);
                    var _ord = ord(_char);
                    if (_ord >= 48 && _ord <= 57) _pw_has_number = true;
                    if (string_pos(_char, _special_chars) > 0) _pw_has_special = true;
                }

                if (account_password_input != "" && !_pw_has_number) {
                    account_message = "Password needs a number.";
                } else if (account_password_input != "" && !_pw_has_special) {
                    account_message = "Password needs a special character.";
                } else if (!variable_global_exists("supabase_access_token")
                    || global.supabase_access_token == "") {
                    account_message = "Please log in again.";
                } else {
                    var _profile_url = "https://pwodiopbnnngkfwqpjrg.supabase.co/auth/v1/user";
                    var _profile_body = ds_map_create();
                    if (_new_email != "") ds_map_add(_profile_body, "email", _new_email);
                    if (account_password_input != "") ds_map_add(_profile_body, "password", account_password_input);
                    var _profile_json = json_encode(_profile_body);
                    ds_map_destroy(_profile_body);

                    var _profile_headers = ds_map_create();
                    ds_map_add(_profile_headers, "Content-Type", "application/json");
                    ds_map_add(_profile_headers, "apikey", "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InB3b2Rpb3Bibm5uZ2tmd3FwanJnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3OTAxNzc0MTQsImV4cCI6MjEwNTc1MzQxNH0.jIDwM76MXF36zZG8S2T79Pu4B9fCG_LeaXfsA9W7pXQ");
                    ds_map_add(_profile_headers, "Authorization", "Bearer " + global.supabase_access_token);
                    account_request_id = http_request(_profile_url, "PUT", _profile_headers, _profile_json);
                    ds_map_destroy(_profile_headers);

                    if (account_request_id == -1) {
                        account_message = "Could not start the request.";
                    } else {
                        account_busy = true;
                        account_pending_email_change = (_new_email != "");
                        account_message = "Saving account changes...";
                    }
                }
            }
        } else if (over_back) {
            account_open = false;
            account_active_field = 0;
            account_email_input = "";
            account_password_input = "";
            account_message = "";
        } else {
            account_active_field = 0;
        }
    }

    if (account_active_field == 1) {
        if (string_length(keyboard_string) > 64) keyboard_string = string_copy(keyboard_string, 1, 64);
        account_email_input = keyboard_string;
    } else if (account_active_field == 2) {
        if (string_length(keyboard_string) > 128) keyboard_string = string_copy(keyboard_string, 1, 128);
        account_password_input = keyboard_string;
    }

    if (keyboard_check_pressed(vk_tab)) {
        account_active_field = (account_active_field == 1) ? 2 : 1;
        keyboard_string = (account_active_field == 1) ? account_email_input : account_password_input;
    }
    exit;
}

// ---------- Open pause (ESC or cog button) ----------
var _any_drag = (held_block != noone);
if (!_any_drag
&& (keyboard_check_pressed(vk_escape)
    || (mouse_check_button_pressed(mb_left)
        && ui_mouse_over(pause_open_x, pause_open_y, pause_open_w, pause_open_h)))) {
    pause_open     = true;
    pause_selected = 0;
    pause_message  = "";
    exit;
}

round_frames += 1;

if (feedback_timer > 0) {
    feedback_timer -= 1;
    if (feedback_timer <= 0) feedback_text = "";
}

// Language tabs live on the map now, so there is no tab handling in a lesson.
// Blocks being carried (held_block) block the HINT / CHECK buttons.
if (held_block == noone && mouse_check_button_pressed(mb_left)) {

    // --- Level title: click it to see this level's concept card again ---
    if (mouse_y >= slot_area_y_start - 4 && mouse_y <= slot_area_y_start + 8
    && abs(mouse_x - room_width / 2) <= 80) {
        concept_card_reopen();
    }

    // --- Request Hint button ---
    // Each press shows the next of the level's three teaching hints in a pop-up.
    // They explain the idea; none of them says which block goes in which blank.
    // After the third, HINT points to the first blank that isn't right yet (by position only).
	if (mouse_x >= hint_btn_x1 && mouse_x <= hint_btn_x2
	&& mouse_y >= hint_btn_y1 && mouse_y <= hint_btn_y2) {
	    var _lvl   = global.world_levels[current_lesson][current_level];
	    var _hints = variable_struct_exists(_lvl, "hints") ? _lvl.hints : [];
	    var _count = array_length(_hints);

	    if (hint_level < _count) {
	        hint_level += 1;
	        concept_card_show({ title: level_title, text: _hints[hint_level - 1] },
	            "HINT " + string(hint_level) + " OF " + string(_count), "hint", hint_level, _count);
	    } else {
	        // All hints used: say WHERE the first problem is, never WHAT goes there.
	        var _hint_slot = -1;
	        for (var i = 0; i < word_count; i++) {
	            if (slot_occupant[i] == noone || slot_occupant[i].word_text != slot_answer[i]) {
	                _hint_slot = i;
	                break;
	            }
	        }

	        var _text;
	        if (_hint_slot == -1) {
	            _text = "Every blank looks right. Press CHECK to run your code!";
	        } else if (slot_occupant[_hint_slot] == noone) {
	            _text = "Blank " + string(_hint_slot + 1) + " (counting from the top left) is still empty. "
	                  + "Read hint " + string(_count) + " again, then pick the block that fits.";
	        } else {
	            _text = "Blank " + string(_hint_slot + 1) + " (counting from the top left) doesn't fit yet. "
	                  + "Read hint " + string(_count) + " again and try a different block there.";
	        }
	        concept_card_show({ title: level_title, text: _text }, "CHECK YOUR WORK", "check");
	    }
		hints_used += 1;
	}

	// --- Check button ---
	if (mouse_x >= check_btn_x1 && mouse_x <= check_btn_x2
	&& mouse_y >= check_btn_y1 && mouse_y <= check_btn_y2) {

	    var all_filled  = true;
	    var all_correct = true;

	    for (var i = 0; i < word_count; i++) {
	        if (slot_occupant[i] == noone) {
	            all_filled = false;
	        } else if (slot_occupant[i].word_text != slot_answer[i]) {
	            all_correct = false;
	        }
	    }

	    if (!all_filled) {
	        feedback_text  = "Fill in all blocks!";
	        feedback_timer = 90;
	        feedback_is_hint = false;

	    } else if (all_correct) {
	    scr_gameplay_feedback(GameplayFeedback.CorrectAnswer);
	    var xp_earned    = max(min_xp, base_xp - (mistake_count * mistake_penalty));
	    var coins_earned = xp_earned;               // 1 XP = 1 coin

	    language_scores[current_lesson] += xp_earned;
	    global.lesson_scores[current_lesson] = language_scores[current_lesson];
	    progress_earn(coins_earned);                // pay out now (saves to Supabase)
	    var _streak = scr_streak_record_lesson();

	    // Mark the level complete on the map and show its program output there
	    global.world_progress[current_lesson].completed[current_level] = true;
	    var level_data = global.world_levels[current_lesson][current_level];
	    global.map_output = variable_struct_exists(level_data, "output")
	        ? "Output: " + level_data.output : "";

	    // Data for the Level Complete screen
	    lc_xp       = xp_earned;
	    lc_coins    = coins_earned;
	    lc_mistakes = mistake_count;
	    lc_streak   = global.user_streak;
	    lc_lang     = lesson_names[current_lesson];
	    lc_level    = current_level;
	    lc_output   = variable_struct_exists(level_data, "output") ? level_data.output : "";
		lc_hints    = hints_used;
	    lc_time     = round_frames / game_get_speed(gamespeed_fps);
	    level_complete_open = true;                 // next round is set up on CONTINUE

	    } else {
	        mistake_count += 1;
	        scr_gameplay_feedback(GameplayFeedback.WrongAnswer);
	        feedback_text  = "Try again.";
	        feedback_timer = 90;
	        feedback_is_hint = false;
	    }
	}
}
