/// obj_game - Create Event

gpu_set_texfilter(false); // crisp pixel scaling, no blur

// ---------- Account settings ----------
account_open = false;
account_active_field = 0; // 0 = none, 1 = email, 2 = password
account_email_input = "";
account_password_input = "";
account_message = "";
account_request_id = -1;
account_busy = false;
account_pending_email_change = false;

// ---------- Languages (level data lives in scr_python_levels / scr_world_levels) ----------
lesson_names[0] = "Python";
lesson_names[1] = "C";
lesson_names[2] = "C++";

lesson_count = array_length(lesson_names);

// ---------- Language tab layout (tabs are shown on the level-select map) ----------
lang_button_width   = 60;
lang_button_height  = 14;
lang_button_spacing = 4;
lang_button_y       = 4;

var start_x = 10; // Leave the top-right corner clear for the language logo.

for (var i = 0; i < lesson_count; i++) {
    lang_button_x[i] = start_x + i * (lang_button_width + lang_button_spacing);
}

// ---------- Shared layout constants used by scr_setup_lesson ----------
row_height   = 26;  // height of every slot AND every bank chip
row_spacing  = 4;   // vertical gap between wrapped rows
chip_spacing = 4;   // horizontal gap between chips in the same row
chip_padding = 12;  // extra width added to a token's raw text width
side_margin  = 10;  // left/right margin for both the slot area and bank area

slot_area_y_start = lang_button_y + lang_button_height + 8;


// -------- Session state shared by the map and the lessons ---------
if (!variable_global_exists("lesson_scores")) {
    global.selected_level    = 0;
    global.selected_language = 0; // Python by default
    global.lesson_scores     = [0, 0, 0];
    global.map_output        = "";

    // First visit: start on the language picked in the settings menu, if any.
    if (variable_global_exists("current_lesson_language") && global.current_lesson_language != "None") {
        for (var i = 0; i < lesson_count; i++) {
            if (lesson_names[i] == global.current_lesson_language) {
                global.selected_language = i;
                break;
            }
        }
    }
}
current_lesson = global.selected_language;

// ---------- Score (XP), one per language, like Duolingo ----------
language_scores = global.lesson_scores;

base_xp          = 10; // XP for a perfect first-try correct answer
mistake_penalty  = 2;  // XP lost per wrong Check attempt before getting it right
min_xp           = 2;  // floor — a messy correct answer still earns something

mistake_count = 0; // wrong Check presses on the CURRENT round only
feedback_is_hint = false;

// ---------- Level Complete screen ----------
level_complete_open = false;
lc_xp       = 0;   // XP earned this level
lc_coins    = 0;   // coins earned this level
lc_mistakes = 0;
lc_streak   = 0;
lc_lang     = "";
lc_hover    = -1;  // 0 = CONTINUE, 1 = MENU
lc_hints    = 0;   // hints used this level
lc_time     = 0;   // seconds taken this level
lc_level    = 0;   // level number just finished (0-based)
lc_output   = "";  // what the finished program prints

// ---------- Per-round tracking (reset in scr_setup_lesson) ----------
hints_used   = 0;
round_frames = 0;

lc_btn_label = ["CONTINUE", "MENU"];
lc_btn_h = 16;
lc_btn_y = 196;
lc_btn_w = [ui_button_width(lc_btn_label[0]), ui_button_width(lc_btn_label[1])];
var _lc_gap   = 8;
var _lc_row_w = lc_btn_w[0] + _lc_gap + lc_btn_w[1];
lc_btn_x = [(room_width - _lc_row_w) / 2, 0];
lc_btn_x[1] = lc_btn_x[0] + lc_btn_w[0] + _lc_gap;

// ---------- Pause menu ----------
pause_open            = false;
pause_settings_active = false;   // true while the audio settings panel is open FROM the pause menu
pause_selected        = 0;
pause_hover           = -1;
pause_message         = "";

pause_labels = ["RESUME", "SETTINGS", "QUIT"];
pause_btn_h   = 18;
pause_btn_gap = 8;
pause_btn_y0  = 80;
pause_btn_w   = 110;
for (var i = 0; i < array_length(pause_labels); i++) {
    pause_btn_w = max(pause_btn_w, ui_button_width(pause_labels[i]));
}
pause_btn_x = (room_width - pause_btn_w) / 2;

// Pause button (top-left). The button is spr_pause's 16x16 canvas; its bars
// (1px padding top/bottom) line up exactly with the language tab row.
pause_open_w = sprite_get_width(spr_pause);
pause_open_h = sprite_get_height(spr_pause);
pause_open_x = 1;                   // bars start at x = 4, matching the old margin
pause_open_y = lang_button_y - 1;   // bars span the same 14px as the tabs

// ---------- Shared level data and progress, indexed by language ----------
// Progress is session-local. Each language keeps its own completion list.
global.world_levels = [scr_python_levels(), scr_c_levels(), scr_cpp_levels()];
current_level = global.selected_level;
if (!variable_global_exists("world_progress")) {
    global.world_progress = [];
    for (var language = 0; language < lesson_count; language++) {
        global.world_progress[language] = {
            completed: array_create(array_length(global.world_levels[language]), false)
        };
    }
}

// MINIMAP LAYOUT: 32px sprites, five markers per row in the 256x240 room.
map_columns     = 5;
map_marker_size = 32;
map_start_x     = 16;
map_start_y     = 112;
map_spacing_x   = 48;
map_spacing_y   = 64;
map_selected    = clamp(global.selected_level, 0, array_length(global.world_levels[current_lesson]) - 1);
map_character   = noone;
if (room == rm_minimap_levelselect) {
    for (var i = 0; i < array_length(global.world_levels[current_lesson]); i++) {
        var marker = instance_create_layer(map_start_x + (i mod map_columns) * map_spacing_x,
            map_start_y + (i div map_columns) * map_spacing_y, "Instances", obj_minimap_level_markers);
        marker.level_index = i;
    }
    map_character = instance_create_layer(
        map_start_x + (map_selected mod map_columns) * map_spacing_x,
        map_start_y + (map_selected div map_columns) * map_spacing_y - 32,
        "Instances", obj_minimap_character_sprite);
}

// LANGUAGE LOGO: same top-right position on the minimap and in every lesson.
instance_create_layer(room_width - 36, 2, "Instances", obj_minimap_language_sprites);

// Level-mode drawing state (scr_setup_level fills these in)
fixed_n         = 0;
goal_text       = "";
hint_level      = 0;
level_title     = "";
code_text_scale = 1;
word_count      = 0;

feedback_text  = "";
feedback_timer = 0;
held_block     = noone;

// Gameplay feedback: remember the camera position while a wrong answer shakes it.
shake_camera       = -1;
shake_origin_x     = 0;
shake_origin_y     = 0;
shake_remaining_us = 0;

// GAME MODES (local demo): PRACTICE / CHALLENGE / QUIZ / BOSS pick their own level (scr_game_modes)
if (room == rm_lesson && mode_is_active()) mode_start();

// GAMEPLAY MAGNET: create once per lesson, never on the level-select map.
if (room == rm_lesson && !instance_exists(obj_magnet_hand_grabber)) {
    instance_create_layer(0, 0, "Instances", obj_magnet_hand_grabber);
}
