/// obj_main_menu - Create

// Create the screen-fitting object once, as early as possible
if (!instance_exists(obj_display)) {
    instance_create_depth(0, 0, 0, obj_display);
}

// Title screen: game name + START + SETTINGS.

title_text = "BINARY BRAINS";

// Button labels, top to bottom
buttons  = ["START", "SETTINGS"];
selected = 0;          // which button is highlighted (0 = START)

// Layout: all buttons share one width (the widest label) so they line up
btn_height  = 18;
btn_spacing = 8;       // gap between buttons
btn_width   = 0;
for (var i = 0; i < array_length(buttons); i++) {
    btn_width = max(btn_width, ui_button_width(buttons[i]));
}
btn_width = max(btn_width, 96);              // never narrower than 96 px
btn_x  = (room_width - btn_width) / 2;       // centered
btn_y0 = 120;                                // top of the first button

message_text = "";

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