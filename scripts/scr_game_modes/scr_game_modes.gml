/// scr_game_modes - PRACTICE, CHALLENGE, QUIZ and BOSS (local demo build)
/// All four reuse the Story lesson (rm_lesson + obj_game + the same levels).
/// Story mode itself is unchanged.
///   PRACTICE  - random levels, no limit, Level Complete screen after each
///   CHALLENGE - solve as many random levels as you can in 90 seconds
///   QUIZ      - 5 random levels in a row; first-try answers score a point
///   BOSS      - the hardest (last) level with 3 lives; each wrong CHECK costs one

#macro MODE_CHALLENGE_SECONDS 90
#macro MODE_QUIZ_QUESTIONS    5
#macro MODE_BOSS_LIVES        3

/// True when one of the four extra modes is running (false for STORY).
function mode_is_active() {
    if (!variable_global_exists("selected_mode")) return false;
    var _m = global.selected_mode;
    return (_m == "PRACTICE" || _m == "CHALLENGE" || _m == "QUIZ" || _m == "BOSS");
}

/// Called from obj_game Create (lesson room) before the first board is built.
function mode_start() {
    var _n = array_length(global.world_levels[current_lesson]);
    global.mode_state = {
        mode:         global.selected_mode,
        solved:       0,                       // levels finished
        points:       0,                       // QUIZ: first-try answers
        total:        1,                       // QUIZ: question number on screen
        quiz_count:   min(MODE_QUIZ_QUESTIONS, _n),
        hearts:       MODE_BOSS_LIVES,         // BOSS: lives left
        time_left:    MODE_CHALLENGE_SECONDS * game_get_speed(gamespeed_fps),
        queue:        [],                      // QUIZ: levels still to ask
        finished:     false,
        result_title: "",
        result_text:  ""
    };

    var _first = irandom(_n - 1);
    if (global.selected_mode == "BOSS") _first = _n - 1;          // hardest = last level
    if (global.selected_mode == "QUIZ") {
        var _order = [];
        for (var i = 0; i < _n; i++) _order[i] = i;
        for (var i = _n - 1; i > 0; i--) {                         // shuffle
            var j = irandom(i);
            var t = _order[i]; _order[i] = _order[j]; _order[j] = t;
        }
        _first = _order[0];
        for (var i = 1; i < global.mode_state.quiz_count; i++) array_push(global.mode_state.queue, _order[i]);
    }

    current_level         = _first;
    global.selected_level = _first;
    if (!instance_exists(obj_mode_controller)) instance_create_depth(0, 0, -9000, obj_mode_controller);
}

/// A random level of the current language, different from the one on screen.
function mode_random_level() {
    var _g = instance_find(obj_game, 0);
    var _n = array_length(global.world_levels[_g.current_lesson]);
    if (_n <= 1) return 0;
    var _pick = irandom(_n - 1);
    while (_pick == _g.current_level) _pick = irandom(_n - 1);
    return _pick;
}

/// Builds a new board for level _n (same builder Story uses).
function mode_load_level(_n) {
    with (obj_game) {
        level_complete_open   = false;
        current_level         = _n;
        global.selected_level = _n;
        scr_build_board();
    }
}

/// Short message under the buttons.
function mode_feedback(_text) {
    with (obj_game) {
        feedback_text    = _text;
        feedback_timer   = 60;
        feedback_is_hint = true;
    }
}

/// Ends the mode and shows the results screen.
function mode_finish(_title, _text) {
    var s = global.mode_state;
    s.finished     = true;
    s.result_title = _title;
    s.result_text  = _text;
    with (obj_game) {
        pause_open          = false;
        level_complete_open = false;
    }
}

/// What happens after a level is solved, per mode.
function mode_after_solve() {
    var s = global.mode_state;
    s.solved += 1;
    switch (s.mode) {
        case "PRACTICE":
            mode_load_level(mode_random_level());
            break;

        case "CHALLENGE":
            mode_load_level(mode_random_level());
            mode_feedback("CORRECT! +1");
            break;

        case "QUIZ":
            if (array_length(s.queue) == 0) {
                var _grade = (s.points == s.quiz_count) ? "PERFECT!"
                           : ((s.points * 2 >= s.quiz_count) ? "NICE WORK!" : "KEEP PRACTICING!");
                mode_finish("QUIZ DONE",
                    "SCORE: " + string(s.points) + " / " + string(s.quiz_count)
                    + "\n(first-try answers)\n\n" + _grade);
            } else {
                var _next = s.queue[0];
                array_delete(s.queue, 0, 1);
                s.total += 1;
                mode_load_level(_next);
                mode_feedback("NEXT QUESTION!");
            }
            break;

        case "BOSS":
            mode_finish("BOSS DEFEATED!",
                "YOU BEAT THE HARDEST LEVEL\nWITH " + string(s.hearts)
                + ((s.hearts == 1) ? " LIFE" : " LIVES") + " LEFT!");
            break;
    }
}