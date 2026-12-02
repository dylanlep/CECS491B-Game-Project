/// obj_mode_controller - End Step

if (!instance_exists(obj_game)) exit;
var s = global.mode_state;
if (s.finished) exit;
var g = instance_find(obj_game, 0);

// --- A level was just solved (PRACTICE keeps the normal Level Complete screen) ---
if (g.level_complete_open && s.mode != "PRACTICE") {
    if (s.mode == "QUIZ" && g.lc_mistakes == 0) s.points += 1;
    g.level_complete_open = false;
    mode_after_solve();
    last_mistakes = 0;
    exit;
}

// --- Wrong CHECKs (BOSS: each one costs a life) ---
if (g.mistake_count < last_mistakes) last_mistakes = g.mistake_count;   // a new level started
if (g.mistake_count > last_mistakes) {
    if (s.mode == "BOSS") {
        s.hearts -= (g.mistake_count - last_mistakes);
        if (s.hearts <= 0) {
            s.hearts = 0;
            mode_finish("DEFEATED!", "THE BOSS WINS THIS TIME.\n3 WRONG ANSWERS.\n\nTRY AGAIN!");
        } else {
            g.feedback_text    = "OUCH! LIVES LEFT: " + string(s.hearts);
            g.feedback_timer   = 90;
            g.feedback_is_hint = false;
        }
    }
    last_mistakes = g.mistake_count;
}

// --- CHALLENGE countdown (paused while a menu or a concept card is open) ---
if (s.mode == "CHALLENGE" && !s.finished) {
    var _paused = g.pause_open || g.pause_settings_active || g.account_open
               || instance_exists(obj_concept_card);
    if (!_paused) s.time_left -= 1;
    if (s.time_left <= 0) {
        s.time_left = 0;
        mode_finish("TIME'S UP!", "YOU SOLVED " + string(s.solved)
            + ((s.solved == 1) ? " LEVEL" : " LEVELS")
            + "\nIN " + string(MODE_CHALLENGE_SECONDS) + " SECONDS!");
    }
}