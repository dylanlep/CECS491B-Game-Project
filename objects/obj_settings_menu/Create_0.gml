//obj_settings_menu - create
//hamburger icon menu
is_open = false;
open_guard = 0;

// --- Dropdown panel look (position is worked out in Step so it stays on screen) ---
panel_w = 208;
pad     = 4;        // space inside the border
head_h  = 16;       // title bar
row_h   = 16;
foot_h  = 14;       // hint line at the bottom
panel_x = 0;
panel_y = 0;
panel_h = 0;
hover_icon = false;
notice = "";        // short warning, e.g. when the last language can't be removed
notice_timer = 0;

col_row_hi = make_color_rgb(50, 50, 104);
col_line   = make_color_rgb(70, 70, 120);
col_dim    = make_color_rgb(140, 140, 180);
col_hint   = make_color_rgb(105, 105, 150);
col_warn   = make_color_rgb(255, 170, 70);

// Title for each menu_level
page_title = ["SETTINGS", "LANGUAGES", "ADD / REMOVE", "CURRENT LESSON", "DIFFICULTY"];

//general settings...
option[0, 0] = "Language Lessons";
option[0, 1] = "Difficulty";
option[0, 2] = "Close Menu";

//language settings menu
option[1, 0] = "Add/Remove Language";
option[1, 1] = "Select current lesson";
option[1, 2] = "Back";

//add lang sub menu
option[2, 0] = "Python";
option[2, 1] = "C";
option[2, 2] = "Java";
option[2, 3] = "Back";



//Language options
option_selected[1, 0] = true;
option_selected[1, 1] = false;
option_selected[1, 2] = false;
option_selected[1, 3] = false;


//Difficulty section
option[4, 0] = "Easy";
option[4, 1] = "Medium";
option[4, 2] = "Hard";
option[4, 3] = "Back";



global.current_lesson_language = "None";

global.menu_focus = "none";

current_difficulty = "Easy";

// --- Saved selections (languages on, current lesson, difficulty) ---
// Kept in settings.ini so they survive closing the game.
#macro SETTINGS_FILE "settings.ini"

save_settings = function() {
    ini_open(SETTINGS_FILE);
    ini_write_real("Settings", "python", option_selected[1, 0]);
    ini_write_real("Settings", "c",      option_selected[1, 1]);
    ini_write_real("Settings", "java",   option_selected[1, 2]);
    ini_write_string("Settings", "lesson",     global.current_lesson_language);
    ini_write_string("Settings", "difficulty", current_difficulty);
    ini_close();
};

load_settings = function() {
    if (!file_exists(SETTINGS_FILE)) return;
    ini_open(SETTINGS_FILE);
    option_selected[1, 0] = ini_read_real("Settings", "python", 1) != 0;
    option_selected[1, 1] = ini_read_real("Settings", "c",      0) != 0;
    option_selected[1, 2] = ini_read_real("Settings", "java",   0) != 0;
    var _lesson = ini_read_string("Settings", "lesson", "None");
    var _diff   = ini_read_string("Settings", "difficulty", "Easy");
    ini_close();

    // Never end up with no languages on
    if (!option_selected[1, 0] && !option_selected[1, 1] && !option_selected[1, 2]) option_selected[1, 0] = true;

    // Only keep a lesson that is still switched on
    var _names = ["Python", "C", "Java"];
    global.current_lesson_language = "None";
    for (var i = 0; i < 3; i++) {
        if (_lesson == _names[i] && option_selected[1, i]) global.current_lesson_language = _lesson;
    }

    if (_diff == "Easy" || _diff == "Medium" || _diff == "Hard") current_difficulty = _diff;
    global.current_difficulty = current_difficulty;
};

load_settings();
global.current_difficulty = current_difficulty;

op_length = 0;

menu_level = 0;

pos = 0;


// --- Helpers for drawing ---
// What a row says on screen. option[] keeps the names the code checks ("Back", "Python"...).
row_text = function(_level, _i) {
    var _t = option[_level, _i];
    switch (_t) {
        case "Back":                  return "< BACK";
        case "Close Menu":            return "CLOSE";
        case "Language Lessons":      return "LANGUAGES";
        case "Add/Remove Language":   return "ADD / REMOVE";
        case "Select current lesson": return "CURRENT LESSON";
    }
    return string_upper(_t);
};

// How many languages are switched on
langs_on = function() {
    var _n = 0;
    for (var i = 0; i < 3; i++) if (option_selected[1, i]) _n++;
    return _n;
};

// Where the panel goes: under the icon, or above it if there's no room below
place_panel = function() {
    var _vx = 0, _vy = 0, _vw = room_width, _vh = room_height;
    if (view_enabled) {
        _vx = camera_get_view_x(view_camera[0]);
        _vy = camera_get_view_y(view_camera[0]);
        _vw = camera_get_view_width(view_camera[0]);
        _vh = camera_get_view_height(view_camera[0]);
    }
    panel_h = head_h + pad * 2 + op_length * row_h + foot_h;
    panel_x = clamp(bbox_left - 4, _vx + 4, _vx + _vw - panel_w - 4);
    panel_y = bbox_bottom + 4;
    if (panel_y + panel_h > _vy + _vh - 4) panel_y = max(_vy + 4, bbox_top - 4 - panel_h);
};

row_y = function(_i) {
    return panel_y + head_h + pad + _i * row_h;
};