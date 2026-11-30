/// obj_login - Draw Event

draw_set_font(fnt_pixel);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// Keeps field text inside its box. While typing, the END of the text is shown
// (so you can see what you just typed); otherwise the start is shown, cut with ".".
var _pad   = 4;
var _max_w = field_width - _pad * 2;
var _fit = function(_text, _max_w, _show_end) {
	if (string_width(_text) <= _max_w) return _text;
    var _n = string_length(_text);
    if (_show_end) {
        var _start = 1;
        while (_start < _n && string_width(string_copy(_text, _start, _n - _start + 1)) > _max_w) _start++;
        return string_copy(_text, _start, _n - _start + 1);
    }
    while (_n > 1 && string_width(string_copy(_text, 1, _n) + ".") > _max_w) _n--;
	return string_copy(_text, 1, _n) + ".";
};

draw_set_color(c_white);
draw_text(room_width/2, 40, (mode == MODE_LOGIN) ? "LOG IN" : "REGISTER");

if (show_username) {
    var user_box_spr = (active_field == FIELD_USERNAME) ? spr_ui_box_focus : spr_ui_box;
    draw_sprite_stretched(user_box_spr, 0, username_box_x, username_box_y, field_width, field_height);
    draw_set_halign(fa_left);
    draw_text(username_box_x + _pad, username_box_y + field_height/2,
        (username_string == "") ? "NAME" : _fit(username_string, _max_w, active_field == FIELD_USERNAME));
}

var email_box_spr = (active_field == FIELD_EMAIL) ? spr_ui_box_focus : spr_ui_box;
draw_sprite_stretched(email_box_spr, 0, email_box_x, email_box_y, field_width, field_height);
draw_set_halign(fa_left);
draw_text(email_box_x + _pad, email_box_y + field_height/2,
    (email_string == "") ? "EMAIL" : _fit(email_string, _max_w, active_field == FIELD_EMAIL));

var pass_box_spr = (active_field == FIELD_PASSWORD) ? spr_ui_box_focus : spr_ui_box;
draw_sprite_stretched(pass_box_spr, 0, password_box_x, password_box_y, field_width, field_height);
var masked = string_repeat("*", string_length(password_string));
// Stars are always trimmed from the front, so the box looks "full" instead of cut off
draw_text(password_box_x + _pad, password_box_y + field_height/2,
    (password_string == "") ? "PASS" : _fit(masked, _max_w, true));

draw_set_halign(fa_center);
draw_sprite_stretched(spr_ui_box, 0, submit_x1, submit_y1, submit_width, submit_height);
draw_set_color(c_white);
draw_text((submit_x1 + submit_x2) / 2, (submit_y1 + submit_y2) / 2,
    (mode == MODE_LOGIN) ? "LOG IN" : "REGISTER");

draw_set_color(c_aqua);
if (mode == MODE_LOGIN) {
    draw_text(room_width/2, submit_y2 + 8, "FORGOT PASSWORD?");
}
draw_text(room_width/2, toggle_y,
    (mode == MODE_LOGIN) ? "NO ACCOUNT? REGISTER" : "HAVE ACCOUNT? LOG IN");

if (message_text != "") {
    draw_set_color(c_red);
    draw_text_ext(room_width/2, feedback_y, message_text, -1, room_width - 16);
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
