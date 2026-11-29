/// obj_friends_menu - Draw

// Dim the hub behind the panel
draw_set_alpha(0.75);
draw_set_color(c_black);
draw_rectangle(0, 0, room_width, room_height, false);
draw_set_alpha(1);

// Panel
ui_box_draw(px, py, pw, ph);
draw_set_font(fnt_pixel);

// --- Title + X ---
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_aqua);
draw_text(px + pw / 2, title_y, "FRIENDS");
ui_button_draw_ex(close_x, close_y, close_s, close_s, "X", hover_close, col_bad);

// --- Tabs ---
var _n_in = array_length(global.friend_requests_in);
for (var i = 0; i < 3; i++) {
    var _on = (i == tab);
    ui_box_draw(tab_x[i], tab_y, tab_w, tab_h, _on);
    draw_set_font(fnt_pixel);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(_on ? c_yellow : ((i == hover_tab) ? c_white : col_dim));
    draw_text(tab_x[i] + tab_w / 2, tab_y + tab_h / 2, tab_label[i]);
}
// Red badge on REQUESTS when someone is waiting for my answer
if (_n_in > 0) {
    var _bt = (_n_in > 9) ? "9+" : string(_n_in);
    var _bw = string_width(_bt) + 4;
    var _bx = tab_x[1] + tab_w - _bw + 4;
    var _by = tab_y - 7;
    draw_set_color(make_color_rgb(220, 50, 60));
    draw_rectangle(_bx, _by, _bx + _bw - 1, _by + 9, false);
    draw_set_color(c_white);
    draw_text(_bx + _bw / 2, _by + 5, _bt);
}

// --- Content well ---
draw_set_color(col_well);
draw_rectangle(well_x, well_y, well_x + well_w - 1, well_y + well_h - 1, false);
draw_set_color(col_line);
draw_rectangle(well_x, well_y, well_x + well_w - 1, well_y + well_h - 1, true);

var _cx = px + pw / 2;     // centre of the panel

if (tab == 0) {
    // ===== ADD =====
    draw_set_halign(fa_left);
    draw_set_color(col_dim);
    draw_text(box_x, box_y - 8, "FRIEND'S USERNAME");

    ui_box_draw(box_x, box_y, box_w, box_h, true);
    var _ty = box_y + box_h / 2 + 1;
    if (typed == "") {
        draw_set_color(col_dim);
        draw_text(box_x + 6, _ty, "TYPE A NAME...");
    } else {
        draw_set_color(c_yellow);
        draw_text(box_x + 6, _ty, typed);
    }
    // Blinking cursor
    if ((current_time mod 1000) < 500) {
        var _cur_x = box_x + 6 + string_width(typed);
        draw_set_color(c_yellow);
        draw_rectangle(_cur_x, box_y + 4, _cur_x + 1, box_y + box_h - 5, false);
    }
    // Letters used, and the Enter hint
    draw_set_color(col_dim);
    draw_text(box_x, box_y + box_h + 7, "ENTER: SEND");
    draw_set_halign(fa_right);
    draw_set_color((string_length(typed) >= max_name) ? col_warn : col_dim);
    draw_text(box_x + box_w, box_y + box_h + 7, string(string_length(typed)) + "/" + string(max_name));

    ui_button_draw_ex(send_x, send_y, send_w, send_h, send_label, hover_send, (typed == "") ? col_dim : c_white);

    // My own username, so I can tell friends what to type
    draw_set_font(fnt_pixel);
    draw_set_valign(fa_middle);
    draw_set_color(col_line);
    draw_rectangle(well_x + 8, send_y + 28, well_x + well_w - 9, send_y + 28, false);
    draw_set_halign(fa_center);
    draw_set_color(col_dim);
    draw_text(_cx, send_y + 40, "YOUR USERNAME");
    draw_set_color(c_aqua);
    draw_text(_cx, send_y + 53, (global.friends_my_name != "") ? string_upper(global.friends_my_name) : "...");
} else {
    // ===== REQUESTS / FRIENDS =====
    var _mid = well_y + well_h / 2;
    draw_set_halign(fa_center);
    if (!global.friends_loaded) {
        draw_set_color(col_dim);
        draw_text(_cx, _mid, "LOADING" + string_repeat(".", (current_time div 300) mod 4));
    } else if (array_length(items) == 0) {
        if (tab == 1) {
            draw_set_color(c_white);
            draw_text(_cx, _mid - 8, "NO REQUESTS RIGHT NOW");
            draw_set_color(col_dim);
            draw_text(_cx, _mid + 8, "SEND ONE FROM THE ADD TAB");
        } else {
            draw_set_color(c_white);
            draw_text(_cx, _mid - 24, "NO FRIENDS YET");
            draw_set_color(col_dim);
            draw_text(_cx, _mid - 8, "ADD SOMEONE TO GET STARTED");
            ui_button_draw_ex(empty_x, empty_y, empty_w, 16, empty_label, hover_empty);
        }
    }

    // Rows
    for (var i = 0; i < array_length(items); i++) {
        var _it = items[i];
        if (_it.y < 0) continue;
        draw_set_font(fnt_pixel);
        draw_set_valign(fa_middle);
        draw_set_halign(fa_left);

        if (_it.kind == "head") {
            draw_set_color(col_dim);
            draw_text(list_x + 2, _it.y + 6, _it.label);
            var _lx = list_x + 6 + string_width(_it.label);
            draw_set_color(col_line);
            draw_rectangle(_lx, _it.y + 6, list_x + list_w - 1, _it.y + 6, false);
            continue;
        }

        // Row background (lighter under the mouse), yellow edge = waiting for my answer
        draw_set_color((i == hover_row) ? col_row_hi : col_row);
        draw_rectangle(list_x, _it.y, list_x + list_w - 1, _it.y + _it.h - 1, false);
        if (_it.kind == "in") {
            draw_set_color(c_yellow);
            draw_rectangle(list_x, _it.y, list_x + 1, _it.y + _it.h - 1, false);
        }

        // Avatar: first letter on a coloured square
        var _ax = list_x + 4;
        var _ay = _it.y + 4;
        draw_set_color(avatar_colour(_it.name));
        draw_rectangle(_ax, _ay, _ax + 13, _ay + 13, false);
        draw_set_halign(fa_center);
        draw_set_color(make_color_rgb(26, 26, 58));
        draw_text(_ax + 7, _ay + 7, string_upper(string_char_at(_it.name, 1)));

        // Name + detail line, cut to the space left of the buttons
        var _nx = _ax + 18;
        var _bleft = list_x + list_w;
        for (var b = 0; b < array_length(btns); b++) {
            if (btns[b].y == _it.y + 3) _bleft = min(_bleft, btns[b].x);
        }
        var _max_w = _bleft - 3 - _nx;

        var _detail, _dcol;
        switch (_it.kind) {
            case "in":  _detail = "NEW REQUEST"; _dcol = c_yellow; break;
            case "out": _detail = "WAITING...";  _dcol = col_dim;  break;
            default:    _detail = string(_it.xp) + " XP"; _dcol = make_color_rgb(255, 221, 0); break;
        }
        draw_set_halign(fa_left);
        draw_set_color(c_white);
        draw_text(_nx, _it.y + 6, ui_clip_text(string_upper(_it.name), _max_w));
        draw_set_color(_dcol);
        draw_text(_nx, _it.y + 16, ui_clip_text(_detail, _max_w));
    }

    // Row buttons
    for (var b = 0; b < array_length(btns); b++) {
        var _b = btns[b];
        ui_button_draw_ex(_b.x, _b.y, _b.w, 16, _b.label, b == hover_btn, _b.col);
    }

    // Scroll bar (only when the list is longer than the well)
    if (max_scroll > 0) {
        var _sx = well_x + well_w - 5;
        var _shown = 0;
        for (var i = 0; i < array_length(items); i++) if (items[i].y >= 0) _shown++;
        var _th = max(10, list_h * _shown / array_length(items));
        var _tpos = list_y + (list_h - _th) * scroll / max_scroll;
        draw_set_color(col_line);
        draw_rectangle(_sx, list_y, _sx + 2, list_y + list_h - 1, false);
        draw_set_color(col_dim);
        draw_rectangle(_sx, _tpos, _sx + 2, _tpos + _th - 1, false);
    }
}

// --- Status line: server answer, or key hints ---
draw_set_font(fnt_pixel);
draw_set_halign(fa_center);
draw_set_valign(fa_top);
if (global.friends_message != "") {
    draw_set_color(msg_colour(global.friends_message));
    draw_text_ext(_cx, msg_y, global.friends_message, 10, pw - 16);
} else {
    draw_set_color(col_hint);
    draw_text(_cx, msg_y + 6, (tab == 0) ? "TAB: NEXT    ESC: CLOSE" : "WHEEL: SCROLL   ESC: CLOSE");
}

// Reset so other objects aren't affected
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_alpha(1);