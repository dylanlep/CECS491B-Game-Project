/// obj_friends_menu - Step

if (ignore_clicks > 0) { ignore_clicks--; keyboard_string = ""; exit; }
var _click = mouse_check_button_pressed(mb_left);

// --- CLOSE (X button or Esc) ---
hover_close = ui_mouse_over(close_x, close_y, close_s, close_s);
if ((hover_close && _click) || keyboard_check_pressed(vk_escape)) {
    keyboard_string = "";
    instance_destroy();
    exit;
}

var _n_in  = array_length(global.friend_requests_in);
var _n_out = array_length(global.friend_requests_out);
var _n_fr  = array_length(global.friends);

// --- Tabs (click one, or TAB for the next) ---
var _new_tab = tab;
hover_tab = -1;
for (var i = 0; i < 3; i++) {
    if (ui_mouse_over(tab_x[i], tab_y, tab_w, tab_h)) {
        hover_tab = i;
        if (_click) { _new_tab = i; _click = false; }   // this click only switches tabs
    }
}
if (keyboard_check_pressed(vk_tab)) _new_tab = (tab + 1) mod 3;

// Empty FRIENDS tab has an "ADD A FRIEND" shortcut
hover_empty = (tab == 2 && global.friends_loaded && _n_fr == 0
               && ui_mouse_over(empty_x, empty_y, empty_w, 16));
if (hover_empty && _click) { _new_tab = 0; _click = false; }

if (_new_tab != tab) {
    tab = _new_tab;
    confirm_id = -1;
    scroll = 0;
    keyboard_string = typed;
}

// --- ADD tab: type a username, SEND REQUEST (or Enter) ---
if (tab == 0) {
    typed = string_copy(string_replace_all(keyboard_string, "\t", ""), 1, max_name);
    keyboard_string = typed;
    hover_send = ui_mouse_over(send_x, send_y, send_w, send_h);
    if ((hover_send && _click) || keyboard_check_pressed(vk_enter)) {
        friends_send(typed);
    }
    exit;
}

// --- REQUESTS / FRIENDS tabs: build the list (headings + rows) ---
items = [];
if (tab == 1) {
    if (_n_in > 0) {
        array_push(items, { kind: "head", label: "INCOMING (" + string(_n_in) + ")", h: head_h, y: -1 });
        for (var i = 0; i < _n_in; i++) {
            var _r = global.friend_requests_in[i];
            array_push(items, { kind: "in", id: _r.id, name: _r.name, xp: 0, h: row_h, y: -1 });
        }
    }
    if (_n_out > 0) {
        array_push(items, { kind: "head", label: "SENT (" + string(_n_out) + ")", h: head_h, y: -1 });
        for (var i = 0; i < _n_out; i++) {
            var _r = global.friend_requests_out[i];
            array_push(items, { kind: "out", id: _r.id, name: _r.name, xp: 0, h: row_h, y: -1 });
        }
    }
} else if (_n_fr > 0) {
    array_push(items, { kind: "head", label: "YOUR FRIENDS (" + string(_n_fr) + ")", h: head_h, y: -1 });
    for (var i = 0; i < _n_fr; i++) {
        var _r = global.friends[i];
        array_push(items, { kind: "friend", id: _r.id, name: _r.name, xp: _r.xp, h: row_h, y: -1 });
    }
}
var _count = array_length(items);

// --- Scrolling (mouse wheel or UP / DOWN) ---
// max_scroll = first item that still lets the last items fill the list
max_scroll = 0;
var _fill = -item_gap;
for (var i = _count - 1; i >= 0; i--) {
    _fill += items[i].h + item_gap;
    if (_fill > list_h) { max_scroll = i + 1; break; }
}
var _wheel = mouse_wheel_down() - mouse_wheel_up()
           + keyboard_check_pressed(vk_down) - keyboard_check_pressed(vk_up);
scroll = clamp(scroll + _wheel, 0, max_scroll);

// Place the items that fit
var _iy = list_y;
for (var i = scroll; i < _count; i++) {
    if (_iy + items[i].h > list_y + list_h) break;
    items[i].y = _iy;
    _iy += items[i].h + item_gap;
}

// --- Buttons on each row (right side) ---
btns = [];
hover_row = -1;
var _right = list_x + list_w - 3;
for (var i = 0; i < _count; i++) {
    var _it = items[i];
    if (_it.y < 0 || _it.kind == "head") continue;
    if (ui_mouse_over(list_x, _it.y, list_w, _it.h)) hover_row = i;

    var _labels, _acts, _cols;
    switch (_it.kind) {
        case "in":  _labels = ["ACCEPT", "NO"]; _acts = ["accept", "decline"]; _cols = [col_good, col_bad]; break;
        case "out": _labels = ["CANCEL"];       _acts = ["cancel"];            _cols = [c_white];          break;
        default:
            _labels = [(confirm_id == _it.id) ? "SURE?" : "REMOVE"];
            _acts   = ["remove"];
            _cols   = [(confirm_id == _it.id) ? col_bad : c_white];
            break;
    }
    var _bx = _right;
    for (var b = array_length(_labels) - 1; b >= 0; b--) {
        var _bw = ui_button_width(_labels[b]);
        _bx -= _bw;
        array_push(btns, { x: _bx, y: _it.y + 3, w: _bw, label: _labels[b], act: _acts[b], id: _it.id, col: _cols[b] });
        _bx -= 2;
    }
}

// --- Clicks on row buttons ---
hover_btn = -1;
var _hit = false;
for (var b = 0; b < array_length(btns); b++) {
    var _b = btns[b];
    if (ui_mouse_over(_b.x, _b.y, _b.w, 16)) {
        hover_btn = b;
        if (_click) {
            _hit = true;
            switch (_b.act) {
                case "accept":  friends_accept(_b.id);  break;
                case "decline": friends_decline(_b.id); break;
                case "cancel":  friends_remove(_b.id);  break;
                case "remove":                                   // SCRUM-39: two clicks to remove
                    if (confirm_id == _b.id) { friends_remove(_b.id); confirm_id = -1; }
                    else confirm_id = _b.id;
                    break;
            }
        }
    }
}
// Clicking anywhere else cancels a waiting "SURE?"
if (_click && !_hit) confirm_id = -1;