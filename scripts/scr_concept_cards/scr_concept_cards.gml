/// scr_concept_cards - SCRUM-49
/// Concept cards and hint pop-ups. Both use the same panel (obj_concept_card).
///
/// The card for each level lives in the level data itself (the "concept" field in
/// scr_python_levels / scr_world_levels), so every level in every language has one.
/// A card is { title, idea, tip, example, output }:
///   idea    - the concept in real programming terms, each term explained in plain words
///   tip     - a short line on how it looks in this language
///   Wrap a vocabulary term in `backticks` (in idea or tip) to highlight it in the accent colour.
///   example - a tiny program (lines split with \n), output - what it prints
/// TO CHANGE A CARD: edit that level's "concept" struct.

/// Opens the panel.
///   _card   - concept card struct, or { title, text } for a hint
///   _header - small label in the coloured header band
///   _style  - "concept", "hint" or "check" (changes colours and layout)
///   _step / _steps - for hints: which hint this is, out of how many (drawn as pips)
function concept_card_show(_card, _header, _style = "concept", _step = 0, _steps = 0) {
    if (instance_exists(obj_concept_card)) return;
    var _panel = instance_create_depth(0, 0, -15000, obj_concept_card);
    _panel.card   = _card;
    _panel.header = _header;
    _panel.style  = _style;
    _panel.step   = _step;
    _panel.steps  = _steps;
}

/// Called by scr_setup_level (inside obj_game) when a level is built.
/// Shows that level's concept card the first time it is opened this session.
function concept_card_check() {
    if (!variable_global_exists("concept_seen")) global.concept_seen = {};

    var _lvl = global.world_levels[current_lesson][current_level];
    if (!variable_struct_exists(_lvl, "concept")) return;

    var _key = string(current_lesson) + "_" + string(current_level);
    if (variable_struct_exists(global.concept_seen, _key)) return;
    variable_struct_set(global.concept_seen, _key, true);

    concept_card_show(_lvl.concept, "NEW CONCEPT");
}

/// Re-opens the current level's concept card (used when the player clicks the level title).
function concept_card_reopen() {
    var _lvl = global.world_levels[current_lesson][current_level];
    if (variable_struct_exists(_lvl, "concept")) concept_card_show(_lvl.concept, "CONCEPT");
}

/// Draws wrapped text where words wrapped in `backticks` are vocabulary terms, drawn in _hi.
/// The pixel font is monospaced, so each character can be placed (and coloured) by hand.
/// Returns the height used, so the caller knows where the next line starts.
function card_draw_rich(_x, _y, _text, _w, _sep, _col, _hi) {
    var _cw    = string_width("M");
    var _words = string_split(_text, " ");
    var _cx = 0, _cy = 0, _term = false;

    for (var i = 0; i < array_length(_words); i++) {
        var _word = _words[i];
        var _ww   = string_length(string_replace_all(_word, "`", "")) * _cw;
        if (_cx > 0 && _cx + _ww > _w) { _cx = 0; _cy += _sep; }   // wrap before this word

        for (var c = 1; c <= string_length(_word); c++) {
            var _ch = string_char_at(_word, c);
            if (_ch == "`") { _term = !_term; continue; }          // start / end of a term
            draw_set_color(_term ? _hi : _col);
            draw_text(_x + _cx, _y + _cy, _ch);
            _cx += _cw;
        }
        _cx += _cw;   // the space after the word
    }
    return _cy + _sep;
}
