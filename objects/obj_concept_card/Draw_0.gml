/// obj_concept_card - Draw
// Layout (top to bottom): coloured header band, title, the big idea (with `vocabulary terms`
// highlighted), a short "in code" tip, then an editor-style CODE box and a terminal-style OUTPUT box.
// Hint / check panels use the same frame with just the text.

// ---------- Colours: each language has its own accent (same family as the map) ----------
var _lang = instance_exists(obj_game) ? obj_game.current_lesson : 0;
var _accents      = [make_color_rgb(88, 196, 120), make_color_rgb(230, 110, 170), make_color_rgb(160, 120, 235)];
var _accents_dark = [make_color_rgb(30, 78, 50),   make_color_rgb(98, 40, 72),    make_color_rgb(62, 44, 104)];
var _accent      = _accents[_lang];
var _accent_dark = _accents_dark[_lang];
if (style == "hint")  { _accent = make_color_rgb(255, 196, 64); _accent_dark = make_color_rgb(112, 76, 16); }
if (style == "check") { _accent = make_color_rgb(80, 210, 230); _accent_dark = make_color_rgb(24, 84, 98); }

var _body_col  = make_color_rgb(22, 24, 40);
var _text_col  = make_color_rgb(236, 236, 244);
var _soft_col  = make_color_rgb(170, 172, 196);
var _code_bg   = make_color_rgb(12, 12, 22);
var _strip_col = make_color_rgb(40, 42, 64);

// ---------- Fade + slide in ----------
anim = min(1, anim + 0.2);
var _ease = 1 - power(1 - anim, 3);
var _oy   = round((1 - _ease) * 8);
// Hint / check panels shrink to fit their text and sit in the middle of the screen
if (style != "concept") {
    draw_set_font(fnt_pixel);
    ph = 43 + 20 + string_height_ext(card.text, 12, pw - 16) + 12 + btn_h + 8;
    py = round((room_height - ph) / 2);
    btn_y = py + ph - btn_h - 6;   // keep the click area (Begin Step) in line with the drawing
}
var X = px, Y = py + _oy, W = pw, H = ph;

draw_set_alpha(0.75 * _ease);
draw_set_color(c_black);
draw_rectangle(0, 0, room_width, room_height, false);
draw_set_alpha(_ease);

// ---------- Frame: shadow, body, 2 px accent border, header band ----------
draw_set_color(c_black);
draw_rectangle(X + 3, Y + 3, X + W + 3, Y + H + 3, false);
draw_set_color(_accent);
draw_rectangle(X, Y, X + W, Y + H, false);
draw_set_color(_body_col);
draw_rectangle(X + 2, Y + 2, X + W - 2, Y + H - 2, false);
draw_set_color(_accent_dark);
draw_rectangle(X + 2, Y + 2, X + W - 2, Y + 15, false);

draw_set_font(fnt_pixel);
draw_set_valign(fa_middle);
draw_set_halign(fa_left);
draw_set_color(_text_col);
draw_text(X + 8, Y + 9, header);

draw_set_halign(fa_right);
if (style == "hint" && steps > 0) {
    // Hint pips: one square per hint, filled up to this one
    for (var i = 0; i < steps; i++) {
        var _sx = X + W - 10 - (steps - 1 - i) * 10;
        draw_set_color(i < step ? _accent : _strip_col);
        draw_rectangle(_sx - 6, Y + 6, _sx, Y + 12, false);
    }
} else if (style == "concept" && instance_exists(obj_game)) {
    draw_set_color(_accent);
    draw_text(X + W - 8, Y + 9, string_upper(obj_game.lesson_names[_lang]));
}

// ---------- Title, with an accent underline ----------
draw_set_halign(fa_center);
draw_set_valign(fa_top);
var _title_s = min(1.5, (W - 20) / max(1, string_width(card.title)));
draw_set_color(_text_col);
draw_text_transformed(X + W / 2, Y + 21, card.title, _title_s, _title_s, 0);
var _tw = string_width(card.title) * _title_s;
draw_set_color(_accent);
draw_rectangle(X + W / 2 - _tw / 2, Y + 35, X + W / 2 + _tw / 2, Y + 36, false);

var _tx  = X + 8;           // left edge of body text
var _tww = W - 16;          // body text wrap width
var _y   = Y + 43;
draw_set_halign(fa_left);

if (style == "concept") {
    // ---------- The big idea (`terms` are drawn in the accent colour) ----------
    _y += card_draw_rich(_tx, _y, card.idea, _tww, 11, _text_col, _accent) + 3;

    // ---------- Short tip on how it looks in this language ----------
    if (card.tip != "") {
        draw_set_color(_accent);
        draw_text(_tx, _y, ">");
        _y += card_draw_rich(_tx + 12, _y, card.tip, _tww - 12, 11, _soft_col, _accent) + 6;
    }

    if (card.example != "") {
        var _code = string_split(card.example, "\n");
        var _out  = string_split(card.output,  "\n");
        var _bx1 = X + 8, _bx2 = X + W - 8;

        // ---------- CODE box (editor style: title strip, line numbers, coloured strings) ----------
        var _ch = 10 + 3 + array_length(_code) * 9 + 3;
        draw_set_color(_code_bg);
        draw_rectangle(_bx1, _y, _bx2, _y + _ch, false);
        draw_set_color(_strip_col);
        draw_rectangle(_bx1, _y, _bx2, _y + 9, false);
        draw_set_color(_soft_col);
        draw_text_transformed(_bx1 + 4, _y + 1, "CODE", 0.75, 0.75, 0);
        // three little window dots
        draw_set_color(make_color_rgb(230, 90, 90));   draw_rectangle(_bx2 - 22, _y + 3, _bx2 - 19, _y + 6, false);
        draw_set_color(make_color_rgb(240, 200, 70));  draw_rectangle(_bx2 - 15, _y + 3, _bx2 - 12, _y + 6, false);
        draw_set_color(make_color_rgb(90, 200, 110));  draw_rectangle(_bx2 - 8,  _y + 3, _bx2 - 5,  _y + 6, false);

        var _ly = _y + 13;
        for (var i = 0; i < array_length(_code); i++) {
            // line number gutter
            draw_set_color(make_color_rgb(70, 72, 100));
            draw_text_transformed(_bx1 + 3, _ly + 1, string(i + 1), 0.75, 0.75, 0);

            // The font is monospaced, so each character can be coloured on its own:
            // text inside quotes is orange, everything else pale yellow.
            var _line = _code[i];
            var _s    = min(1, (_bx2 - _bx1 - 20) / max(1, string_width(_line)));
            var _cw   = string_width("M") * _s;
            var _in_q = false;
            for (var c = 1; c <= string_length(_line); c++) {
                var _chr = string_char_at(_line, c);
                var _is_q = (_chr == "\"");
                draw_set_color((_in_q || _is_q) ? make_color_rgb(255, 170, 90) : make_color_rgb(240, 232, 150));
                draw_text_transformed(_bx1 + 14 + (c - 1) * _cw, _ly, _chr, _s, _s, 0);
                if (_is_q) _in_q = !_in_q;
            }
            _ly += 9;
        }
        _y += _ch + 2;

        // little arrow: the code above produces the output below
        draw_set_color(_accent);
        draw_triangle(X + W / 2 - 4, _y + 1, X + W / 2 + 4, _y + 1, X + W / 2, _y + 5, false);
        _y += 7;

        // ---------- OUTPUT box (terminal style) ----------
        var _oh = 10 + 3 + array_length(_out) * 10 + 2;
        draw_set_color(c_black);
        draw_rectangle(_bx1, _y, _bx2, _y + _oh, false);
        draw_set_color(_strip_col);
        draw_rectangle(_bx1, _y, _bx2, _y + 9, false);
        draw_set_color(_soft_col);
        draw_text_transformed(_bx1 + 4, _y + 1, "OUTPUT", 0.75, 0.75, 0);
        var _oy2 = _y + 13;
        for (var i = 0; i < array_length(_out); i++) {
            draw_set_color(make_color_rgb(40, 120, 60));
            draw_text(_bx1 + 4, _oy2, ">");
            draw_set_color(make_color_rgb(110, 255, 140));
            draw_text(_bx1 + 16, _oy2, _out[i]);
            _oy2 += 10;
        }
    }
} else {
    // ---------- Hint / check: a label, then the text, with room to breathe ----------
    draw_set_color(_accent);
    draw_text(_tx, _y + 4, style == "hint" ? "THINK ABOUT IT:" : "WHERE TO LOOK:");
    draw_set_color(_text_col);
    draw_text_ext(_tx, _y + 20, card.text, 12, _tww);
}

// ---------- GOT IT! ----------
var _bdy = btn_y + _oy;
ui_button_draw_ex(btn_x, _bdy, btn_w, btn_h, btn_label, hovered, _accent);

// Reset so other objects aren't affected
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_set_alpha(1);
