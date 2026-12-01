/// scr_setup_level()
/// Builds the board for global.world_levels[current_lesson][current_level].

function scr_setup_level() {

    with (obj_block) {
        instance_destroy();
    }

    draw_set_font(scr_ui_font()); // string_width below needs the right font

    var level_row_height = 20;
    var lvl = global.world_levels[current_lesson][current_level];
    level_title = lvl.title;
    goal_text   = lvl.goal;
    hint_level  = 0;   // how many HINT tiers have been shown this round

    // Language menu connection (same rule main's scr_setup_lesson used)
    if (!variable_global_exists("current_lesson_language") || global.current_lesson_language == "None") {
        global.current_lesson_language = lesson_names[current_lesson];
    }

    // SCRUM-49: this level's concept card, the first time it is opened this session
    correct_answer = lvl.answer;
    concept_card_check();

    // Width of every blank in a Fill level: as wide as the widest block,
    // so any block fits any blank (a wrong block must not overflow).
    var fill_w = 0;
    for (var i = 0; i < array_length(lvl.blocks); i++) {
        fill_w = max(fill_w, string_width(lvl.blocks[i]) + chip_padding);
    }

    // Fit longer C/C++ statements into the same small lesson room.
    var widest_line = 0;
    var blank_index = 0;
    for (var L = 0; L < array_length(lvl.lines); L++) {
        var line_width = 0;
        for (var p = 0; p < array_length(lvl.lines[L]); p++) {
            var part = lvl.lines[L][p];
            var part_width = string_width(part);
            if (part == "@") {
                part_width = fill_w;
                if (lvl.mode == "reorder") {
                    part_width = string_width(lvl.answer[blank_index]) + chip_padding;
                }
                blank_index += 1;
            }
            line_width += part_width + chip_spacing;
        }
        widest_line = max(widest_line, line_width);
    }
    code_text_scale = min(1, (room_width - side_margin * 2) / widest_line);
    fill_w *= code_text_scale;

    // =====================================================================
    // PART 1: lay out the code lines (fixed text and blanks, left to right)
    // =====================================================================
    word_count = 0; // number of blanks (obj_block reads this name)
    fixed_n    = 0; // number of fixed-text pieces

    // Reserve the actual hint height so wrapped text never overlaps the code.
    var sy = slot_area_y_start + 12
        + string_height_ext(goal_text, -1, room_width - 20) + 8;

    for (var L = 0; L < array_length(lvl.lines); L++) {
        var line = lvl.lines[L];
        var sx   = side_margin;

        for (var p = 0; p < array_length(line); p++) {
            var part = line[p];

            if (part == "@") {
                var a = lvl.answer[word_count];
                var w = (lvl.mode == "fill") ? fill_w
                    : (string_width(a) + chip_padding) * code_text_scale;

                slot_x[word_count]        = sx;
                slot_y_row[word_count]    = sy;
                slot_w[word_count]        = w;
                slot_answer[word_count]   = a;
                slot_occupant[word_count] = noone;

                word_count += 1;
                sx += w + chip_spacing * code_text_scale;
            } else {
                fixed_text[fixed_n] = part;
                fixed_x[fixed_n]    = sx;
                fixed_y[fixed_n]    = sy + level_row_height / 2;

                fixed_n += 1;
                sx += (string_width(part) + chip_spacing) * code_text_scale;
            }
        }

        sy += level_row_height + row_spacing;
    }

    slot_height = level_row_height;

    // =====================================================================
    // PART 2: shuffle the blocks and lay out the bank (wraps to new rows)
    // =====================================================================
    var n     = array_length(lvl.blocks);
    var order = array_create(n);
    var tries = 0;

    do {
        for (var i = 0; i < n; i++) order[i] = i;
        for (var i = n - 1; i > 0; i--) {
            var j   = irandom(i);
            var tmp = order[i];
            order[i] = order[j];
            order[j] = tmp;
        }

        // Don't start a Reorder level already solved
        var same = true;
        for (var i = 0; i < n; i++) {
            if (order[i] != i) { same = false; break; }
        }
        tries += 1;
    } until (!same || n < 2 || tries > 20);

    var bx = side_margin;
    var by = sy + 6;

    for (var i = 0; i < n; i++) {
        var word = lvl.blocks[order[i]];
        var w    = (string_width(word) + chip_padding) * code_text_scale;

        if (bx + w > room_width - side_margin) {
            bx = side_margin;
            by += level_row_height + row_spacing;
        }

        var inst = instance_create_layer(bx, by, "Instances", obj_block);
        inst.word_text      = word;
        inst.correct_index  = -1; // not used in level mode, checking is by text
        inst.block_width    = w;
        inst.block_height   = level_row_height;
        inst.home_x         = bx;
        inst.home_y         = by;
        inst.current_slot   = -1;
        inst.token_category = scr_classify_token(word);
        inst.base_color     = scr_get_token_color(inst.token_category);

        bx += w + chip_spacing;
    }

    var bank_bottom = by + level_row_height;

    // =====================================================================
    // PART 3: RESET / HINT / CHECK buttons and feedback below everything
    // =====================================================================
    reset_btn_width  = 54;   // SCRUM-58: RESET button (left of HINT)
    hint_btn_width   = 54;
    check_btn_width  = 60;
    check_btn_height = 16;
    hint_btn_height  = check_btn_height;
    control_gap = 6;
    controls_width = reset_btn_width + control_gap + hint_btn_width + control_gap + check_btn_width;
    reset_btn_x1 = (room_width - controls_width) / 2;
    reset_btn_y1 = bank_bottom + 8;
    reset_btn_x2 = reset_btn_x1 + reset_btn_width;
    reset_btn_y2 = reset_btn_y1 + check_btn_height;
    hint_btn_x1 = reset_btn_x2 + control_gap;
    hint_btn_y1 = reset_btn_y1;
    hint_btn_x2 = hint_btn_x1 + hint_btn_width;
    hint_btn_y2 = hint_btn_y1 + hint_btn_height;
    check_btn_x1 = hint_btn_x2 + control_gap;
    check_btn_y1 = hint_btn_y1;
    check_btn_x2 = check_btn_x1 + check_btn_width;
    check_btn_y2 = check_btn_y1 + check_btn_height;

    feedback_y = check_btn_y2 + 8;

    // SCRUM-58: the RESET button draws and handles itself (obj_reset_button)
    if (!instance_exists(obj_reset_button)) instance_create_depth(0, 0, -50, obj_reset_button);

    feedback_text    = "";
    feedback_timer   = 0;
    feedback_is_hint = false;
    mistake_count    = 0;
    hints_used       = 0;
    round_frames     = 0;
}
