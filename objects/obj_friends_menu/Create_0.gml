/// obj_friends_menu - Create
// SCRUM-38 / SCRUM-39: friends screen on top of the Mode Hub.
//   ADD      - send a friend request by username        (SCRUM-38)
//   REQUESTS - accept / decline requests, cancel my own (SCRUM-38)
//   FRIENDS  - my friends, REMOVE with a "SURE?" check  (SCRUM-39)
// All server work is in scr_friends.
// Mouse: tabs, row buttons, wheel scrolls the list, X closes.
// Keys:  TAB next tab, ENTER sends, UP/DOWN scroll, ESC closes.

depth = -10000;
ignore_clicks = 2;          // the click that opened this panel shouldn't press anything

// Forget answers that never arrived (e.g. panel closed while waiting), then load.
friends_init();
global.friends_sync_id   = -1;
global.friends_load_id   = -1;
global.friends_action_id = -1;
global.friends_message   = "";
friends_load();

tab        = 0;             // 0 = ADD, 1 = REQUESTS, 2 = FRIENDS
tab_label  = ["ADD", "REQUESTS", "FRIENDS"];
hover_tab  = -1;
confirm_id = -1;            // friend waiting on the "SURE?" click
typed      = "";
max_name   = 20;
keyboard_string = "";

// --- Colours ---
col_well   = make_color_rgb(14, 14, 34);     // inside of the list area
col_row    = make_color_rgb(34, 34, 74);
col_row_hi = make_color_rgb(50, 50, 104);    // row under the mouse
col_line   = make_color_rgb(70, 70, 120);
col_dim    = make_color_rgb(140, 140, 180);  // labels
col_hint   = make_color_rgb(105, 105, 150);  // key hints
col_good   = make_color_rgb(110, 230, 110);
col_bad    = make_color_rgb(255, 110, 110);
col_warn   = make_color_rgb(255, 170, 70);
avatar_col = [make_color_rgb(90, 200, 250), make_color_rgb(255, 170, 70), make_color_rgb(120, 220, 120),
              make_color_rgb(240, 120, 180), make_color_rgb(170, 140, 255), make_color_rgb(250, 220, 90)];

// --- Panel (8 px margin all round) ---
px = 8;
py = 8;
pw = room_width  - 16;
ph = room_height - 16;

// Header: title + X close button
title_y = py + 12;
close_s = 14;
close_x = px + pw - close_s - 5;
close_y = py + 5;
hover_close = false;

// Tabs: three equal tabs across the panel
tab_gap = 4;
tab_y   = py + 26;
tab_h   = 16;
tab_w   = floor((pw - 16 - tab_gap * 2) / 3);
tab_x   = [];
for (var i = 0; i < 3; i++) tab_x[i] = px + 8 + i * (tab_w + tab_gap);

// Content well: every tab draws inside this box
well_x = px + 8;
well_y = tab_y + tab_h + 2;
well_w = pw - 16;
well_h = 144;

// Status line under the well (server answers, up to 3 lines)
msg_y = well_y + well_h + 3;

// --- ADD tab ---
box_x = well_x + 8;
box_y = well_y + 20;
box_w = well_w - 16;
box_h = 18;
send_label = "SEND REQUEST";
send_w = ui_button_width(send_label);
send_h = 16;
send_x = floor(px + (pw - send_w) / 2);
send_y = box_y + box_h + 18;
hover_send = false;

// --- REQUESTS / FRIENDS lists ---
list_x  = well_x + 3;               // rows
list_w  = well_w - 10;              // leaves room for the scroll bar
list_y  = well_y + 4;
list_h  = well_h - 8;
row_h   = 22;                       // name + a second line of detail
head_h  = 12;                       // "INCOMING (2)" headings
item_gap = 2;
items   = [];                       // what the current tab shows: { kind, id, name, xp, h, y }
btns    = [];                       // buttons on the rows: { x, y, w, label, act, id, col }
hover_btn  = -1;
hover_row  = -1;
scroll     = 0;                     // first item shown
max_scroll = 0;

// Empty FRIENDS tab: shortcut button to the ADD tab
empty_label = "ADD A FRIEND";
empty_w = ui_button_width(empty_label);
empty_x = floor(px + (pw - empty_w) / 2);
empty_y = well_y + 86;
hover_empty = false;

// --- Helpers ---
// Colour for the server's answer line: green = worked, grey = waiting, orange = problem
msg_colour = function(_m) {
    if (_m == "LOADING..." || _m == "PLEASE WAIT...") return col_dim;
    var _good = ["REQUEST SENT TO", "NOW FRIENDS", "DECLINED", "REMOVED", "DONE"];
    for (var i = 0; i < array_length(_good); i++) {
        if (string_pos(_good[i], _m) > 0) return col_good;
    }
    return col_warn;
};

// Same name always gets the same avatar colour
avatar_colour = function(_name) {
    var _sum = 0;
    for (var i = 1; i <= string_length(_name); i++) _sum += ord(string_char_at(_name, i));
    return avatar_col[_sum mod array_length(avatar_col)];
};