/// obj_main_menu - Create

// Create the screen-fitting object once, as early as possible
if (!instance_exists(obj_display)) {
    instance_create_depth(0, 0, 0, obj_display);
}

// Title screen: game name + menu buttons.
// Logged out: START, SETTINGS.
// Logged in:  START, SHOP, FRIENDS, PROFILE, SETTINGS (+ LOGOUT bottom-right).

title_text = "BINARY BRAINS";

selected    = 0;       // which button is highlighted (0 = START)
btn_height  = 18;
logged_in   = false;   // the button list below was built for this login state

// Builds the button list for the current login state (called again if it changes)
build_buttons = function() {
    logged_in = player_logged_in();
    buttons = logged_in ? ["START", "SHOP", "FRIENDS", "PROFILE", "SETTINGS"]
                        : ["START", "SETTINGS"];

    // All buttons share one width (the widest label) so they line up
    btn_width = 0;
    for (var i = 0; i < array_length(buttons); i++) {
        btn_width = max(btn_width, ui_button_width(buttons[i]));
    }
    btn_width   = max(btn_width, 96);              // never narrower than 96 px
    btn_x       = (room_width - btn_width) / 2;    // centered
    btn_spacing = logged_in ? 6 : 8;               // gap between buttons
    btn_y0      = logged_in ? 96 : 120;            // top of the first button
    selected    = clamp(selected, 0, array_length(buttons) - 1);

    // LOGOUT only makes sense while logged in
    if (logged_in && !instance_exists(obj_logout_button)) {
        instance_create_depth(0, 0, depth, obj_logout_button);
    } else if (!logged_in && instance_exists(obj_logout_button)) {
        instance_destroy(obj_logout_button);
    }
};

message_text = "";

// Name / level / coins header (loads coins, XP and the username if needed)
player_header_init();
build_buttons();

// SCRUM-52: load the saved audio settings and start the music manager
// (obj_audio_manager is persistent, so the music keeps playing in every room)
audio_settings_init();
if (!instance_exists(obj_audio_manager)) instance_create_depth(0, 0, 0, obj_audio_manager);

// SCRUM-7: just came back from Google sign-in? Let the login screen read the result.
if (os_browser != browser_not_a_browser
    && (js_google_login_get_param("access_token") != ""
     || js_google_login_get_param("error") != ""
     || js_google_login_get_param("error_description") != "")) {
    room_goto(rm_login);
}