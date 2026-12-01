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

// ---------- Lesson data for each language ----------

lesson_names[0] = "Python";
lesson_names[1] = "C";
lesson_names[2] = "C++";

lesson_count   = array_length(lesson_names);
if (!variable_global_exists("lesson_scores")) {
    global.selected_level = 0;
    global.selected_language = 0;
    global.lesson_scores = [0, 0, 0];
    global.map_output = "";
}
current_lesson = global.selected_language;

// ---------- Language tab layout ----------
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




// ---------- Score (XP), one per language, like Duolingo ----------
language_scores = global.lesson_scores;

base_xp          = 10; // XP for a perfect first-try correct answer
mistake_penalty  = 2;  // XP lost per wrong Check attempt before getting it right
min_xp           = 2;  // floor — a messy correct answer still earns something

mistake_count = 0; // wrong Check presses on the CURRENT round only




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
map_columns = 5;
map_marker_size = 32;
map_start_x = 16;
map_start_y = 112;
map_spacing_x = 48;
map_spacing_y = 64;
map_selected = clamp(global.selected_level, 0, array_length(global.world_levels[current_lesson]) - 1);
map_character = noone;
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

// Level-mode drawing state (scr_setup_level / scr_setup_lesson fill these in)
fixed_n     = 0;
hint_text   = "";
level_title = "";


feedback_text = "";
feedback_timer = 0;
held_block = noone;

// LEVEL NAVIGATION: shared bounds for drawing and clicking the Back button.
back_button_x = 4;
back_button_y = room_height - 20;
back_button_width = 48;
back_button_height = 16;

// Gameplay feedback: remember the camera position while a wrong answer shakes it.
shake_camera = -1;
shake_origin_x = 0;
shake_origin_y = 0;
shake_remaining_us = 0;

if (room != rm_minimap_levelselect) scr_build_board();

// GAMEPLAY MAGNET: create once per lesson, never on the level-select map.
if (room == rm_lesson && !instance_exists(obj_magnet_hand_grabber)) {
    instance_create_layer(0, 0, "Instances", obj_magnet_hand_grabber);
}
