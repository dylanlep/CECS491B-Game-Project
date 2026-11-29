/// obj_audio_settings - Create
// SCRUM-52: basic settings screen (audio), opened from the title screen's SETTINGS.
// Mouse: - / + buttons, click or drag the bar, the MUTE switch, BACK.
// Keys:  up/down pick, left/right change, Enter/Space toggles mute or goes back, Esc.

audio_settings_init();
depth = -10000;
ignore_frames = 2;       // the click that opened the panel shouldn't press anything

row       = 0;           // 0 = MUSIC, 1 = SOUND FX, 2 = MUTE ALL, 3 = BACK
row_count = 4;
hover     = "";          // what the mouse is over
dragging  = -1;          // volume bar being dragged (0 / 1), -1 = none

// --- Colours ---
col_row    = make_color_rgb(34, 34, 74);
col_row_hi = make_color_rgb(50, 50, 104);
col_line   = make_color_rgb(70, 70, 120);
col_dim    = make_color_rgb(140, 140, 180);
col_hint   = make_color_rgb(105, 105, 150);
col_off    = make_color_rgb(45, 45, 80);     // empty bar segment

// --- Panel ---
px = 16;
py = 32;
pw = room_width - 32;
ph = 176;
title_y   = py + 13;
section_y = py + 30;     // "AUDIO" heading

// --- Rows ---
row_label = ["MUSIC", "SOUND FX", "MUTE ALL"];
row_x     = px + 8;
row_w     = pw - 16;
row_h     = 22;
row_y     = [py + 40, py + 66, py + 92];   // top of each row
label_x   = row_x + 5;
btn_s     = 14;                            // size of the - and + buttons
btn_dy    = (row_h - btn_s) / 2;           // centres the buttons in the row
minus_x   = row_x + 73;
bar_x     = minus_x + btn_s + 4;
bar_segs  = 10;                            // one segment = 10%
seg_w     = 6;
bar_w     = bar_segs * seg_w;
bar_h     = 8;
plus_x    = bar_x + bar_w + 4;
value_x   = row_x + row_w - 4;             // % is right-aligned here

// MUTE switch (right side of its row)
sw_w = 26;
sw_h = 12;
sw_x = row_x + row_w - 6 - sw_w;

// BACK
back_label = "BACK";
back_w = ui_button_width(back_label);
back_h = 16;
back_x = floor((room_width - back_w) / 2);
back_y = py + ph - back_h - 8;

// --- Actions ---
after_change = function() {
    audio_apply();
    audio_settings_save();
    sfx_play(snd_click);              // also lets the player hear the new SFX volume
};

change = function(_which, _delta) {   // _which: 0 = music, 1 = sfx
    if (_which == 0) global.audio_music = clamp(round((global.audio_music + _delta) * 10) / 10, 0, 1);
    if (_which == 1) global.audio_sfx   = clamp(round((global.audio_sfx   + _delta) * 10) / 10, 0, 1);
    after_change();
};

// Sets the volume from where the mouse is on the bar. Only saves / clicks when it really changes,
// so dragging doesn't spam the sound.
set_from_bar = function(_which, _mx) {
    var _v   = round(clamp((_mx - bar_x) / bar_w, 0, 1) * 10) / 10;
    var _old = (_which == 0) ? global.audio_music : global.audio_sfx;
    if (_v == _old) return;
    if (_which == 0) global.audio_music = _v;
    if (_which == 1) global.audio_sfx   = _v;
    after_change();
};

toggle_mute = function() {
    global.audio_muted = !global.audio_muted;
    after_change();
};

close = function() {
    sfx_play(snd_click);
    io_clear();
    instance_destroy();
};