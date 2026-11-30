//obj_controller - Create

// This controller is persistent but also placed in rm_main_menu, so every return
// to the main menu made a second copy that ran auto-login again (and jumped
// straight back to the mode hub). Keep only the first one.
if (instance_number(obj_controller) > 1) {
    instance_destroy();
    exit;
}

// The settings dropdown is persistent but used to be placed only in rm_login,
// so auto-login (main menu -> mode hub) skipped it. Create it here instead.
if (!instance_exists(obj_settings_menu)) {
    instance_create_depth(0, 0, -9000, obj_settings_menu);
}

ini_open("saved_login.ini");

if (ini_key_exists("Data", "token")) {
    var _saved_token = ini_read_string("Data", "token", "");
    ini_close();

    
    if (instance_exists(obj_login)) {
        obj_login.message_text = "Authenticating saved session...";
    }
	message_text = "Authenticating saved session...";
	
	
    
    var _headers = ds_map_create();
    ds_map_add(_headers, "Authorization", "Bearer " + _saved_token);
    ds_map_add(_headers, "apikey", SUPABASE_PUBLISHABLE_KEY); 
    var _url = SUPABASE_URL + "/auth/v1/user"; 
    
    global.pending_auth_request_id = http_request(_url, "GET", _headers, "");
    global.pending_auth_mode = "auto_login"; 
	
    
    ds_map_destroy(_headers);
	
} else {
    ini_close();
    if (instance_exists(obj_login)) {
        obj_login.message_text = "enter your login credentials";
		obj_login.show_ui = true;
    }
}
