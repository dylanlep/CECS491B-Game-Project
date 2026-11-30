/// scr_player_header
/// Username, level and coins in the top-left corner of the main menu and the mode hub.
/// Also fills in global.username when the player got in without typing it
/// (auto-login and Google sign-in only save the token).

/// True when someone is logged in.
function player_logged_in() {
    return variable_global_exists("supabase_access_token")
        && is_string(global.supabase_access_token)
        && global.supabase_access_token != "";
}

/// Call from Create: makes sure the header has a name, coins and XP to show.
function player_header_init() {
    if (!variable_global_exists("username"))            global.username = "";
    if (!variable_global_exists("user_info_load_id"))   global.user_info_load_id = -1;
    progress_init();
    if (!player_logged_in()) return;

    // Coins + XP (shared with the shop / lessons)
    if (!global.progress_loaded) progress_load();

    // Username: ask Supabase who this token belongs to, once
    if ((global.username == "" || global.username == "Player") && global.user_info_load_id == -1) {
        var _h = ds_map_create();
        ds_map_add(_h, "apikey", SUPABASE_PUBLISHABLE_KEY);
        ds_map_add(_h, "Authorization", "Bearer " + global.supabase_access_token);
        global.user_info_load_id = http_request(SUPABASE_URL + "/auth/v1/user", "GET", _h, "");
        ds_map_destroy(_h);
    }
}

/// Call from the Async - HTTP event (next to progress_handle_async).
function player_header_handle_async() {
    if (!variable_global_exists("user_info_load_id")) return;
    if (async_load[? "id"] != global.user_info_load_id) return;
    if (async_load[? "status"] == 1) return;   // still downloading
    global.user_info_load_id = -1;

    if (async_load[? "status"] != 0) return;
    var _http = async_load[? "http_status"];
    if (_http < 200 || _http >= 300) return;

    var _d = undefined;
    try { _d = json_parse(async_load[? "result"]); } catch (_e) { _d = undefined; }
    if (!is_struct(_d)) return;

    if (variable_struct_exists(_d, "id"))    global.user_id = _d.id;
    if (variable_struct_exists(_d, "email")) {
        global.email      = _d.email;
        global.user_email = _d.email;
    }

    // Name: username we saved at register, else Google's name, else the email before "@"
    var _name = "";
    if (variable_struct_exists(_d, "user_metadata") && is_struct(_d.user_metadata)) {
        var _m = _d.user_metadata;
        if (variable_struct_exists(_m, "username") && is_string(_m.username)) _name = _m.username;
        else if (variable_struct_exists(_m, "full_name") && is_string(_m.full_name)) _name = _m.full_name;
        else if (variable_struct_exists(_m, "name") && is_string(_m.name)) _name = _m.name;
    }
    if (_name == "" && variable_struct_exists(_d, "email") && is_string(_d.email)) {
        var _at = string_pos("@", _d.email);
        _name = (_at > 1) ? string_copy(_d.email, 1, _at - 1) : _d.email;
    }
    if (_name != "") global.username = _name;
}

/// Draws the two-line header in the top-left corner:
///   NAME
///   LVL 3   COINS 120
/// _max_w keeps it clear of whatever is on the right (e.g. the dropdown icon).
function player_header_draw(_max_w = 200) {
    if (!player_logged_in()) return;

    draw_set_font(fnt_pixel);
    draw_set_halign(fa_left);
    draw_set_valign(fa_middle);

    var _name = (variable_global_exists("username") && global.username != "") ? string_upper(global.username) : "...";
    draw_set_color(c_aqua);
    draw_text(4, 8, ui_clip_text(_name, _max_w));

    var _loading = !global.progress_loaded;
    var _lvl_text = _loading ? "LVL ..." : "LVL " + string(progress_level());
    draw_set_color(c_lime);
    draw_text(4, 19, _lvl_text);

    // Thin XP bar under the level, so progress to the next level is still visible
    var _bar_w = string_width(_lvl_text);
    draw_set_color(c_dkgray);
    draw_rectangle(4, 25, 4 + _bar_w, 26, false);
    if (!_loading) {
        draw_set_color(c_lime);
        draw_rectangle(4, 25, 4 + _bar_w * (progress_xp_in_level() / XP_PER_LEVEL), 26, false);
    }

    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_set_color(c_white);
}