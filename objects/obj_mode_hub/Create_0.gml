/// obj_mode_hub - Create
// Game Mode Hub (SCRUM-15): choose a game mode.
// Game modes in a column, BACK (to the main menu) in the bottom-right corner.
// SHOP / FRIENDS / PROFILE / LOGOUT now live on the main menu.

title_text = "CHOOSE A MODE";

var _modes  = ["STORY", "PRACTICE", "CHALLENGE", "QUIZ", "BOSS", "LEADERBOARD"];
var _extras = ["BACK"];


// Every button gets its own label, x, y and width, stored in matching lists.
btn_label = [];
btn_x     = [];
btn_y     = [];
btn_w     = [];
btn_h     = 16;
mode_count = array_length(_modes);   // buttons 0..mode_count-1 are modes, the rest are extras

// --- Mode column: same width for all, centered (below the name / level / coins header) ---
var _w = 110;
for (var i = 0; i < mode_count; i++) _w = max(_w, ui_button_width(_modes[i]));
var _x = (room_width - _w) / 2;
for (var i = 0; i < mode_count; i++) {
    array_push(btn_label, _modes[i]);
    array_push(btn_x, _x);
    array_push(btn_y, 54 + i * 21);      // 16 px button + 5 px gap
    array_push(btn_w, _w);
}

// --- BACK: bottom-right corner (where LOGOUT used to be; the cheat hint uses bottom-left) ---
var _bw = ui_button_width("< BACK");
array_push(btn_label, "BACK");
array_push(btn_x, room_width - _bw - 4);
array_push(btn_y, room_height - btn_h - 4);
array_push(btn_w, _bw);

selected     = 0;    // STORY highlighted first
message_text = "";


// Name / level / coins header (also loads coins + XP once per login, SCRUM-29)
player_header_init();

// SCRUM-59: still load this account's streak (lessons use it), it just isn't shown here any more.
scr_streak_init();
if (!global.streak_loaded) scr_streak_load();