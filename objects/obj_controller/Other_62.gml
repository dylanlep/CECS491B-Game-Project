//obj_controller - Async-HTTP

// Keep handling streak requests across room changes; this controller persists.
scr_streak_handle_async();

var _request_id = async_load[? "id"];
if (_request_id != global.pending_auth_request_id) exit;

var _request_status = async_load[? "status"];

if (_request_status == 1) exit; 
if (_request_status < 0) {
    if (instance_exists(obj_login)) {
		obj_login.message_text = "Connection failed...";
		obj_login.show_ui = true;
	}
    exit;
}


var _http_status = async_load[? "http_status"];
var _result = async_load[? "result"];
var _data = json_decode(_result);


if (global.pending_auth_mode == "auto_login") {
    if (_http_status >= 200 && _http_status < 300) {
        ini_open("saved_login.ini");
        global.supabase_access_token = ini_read_string("Data", "token", "");
        ini_close();
		
		//extract & save the user id...
		if (ds_map_exists(_data, "id")) {
			global.user_id = _data[? "id"];
			
		} else if (ds_map_exists(_data, "user")) {
            var _user_map = _data[? "user"];
			
            if (is_numeric(_user_map) && ds_exists(_user_map, ds_type_map)) {
                if (ds_map_exists(_user_map, "id")) {
                    global.user_id = _user_map[? "id"];
					
                }
            }
        }
		
        
        if (instance_exists(obj_login)) {
			obj_login.message_text = "Welcome";
		}
		
        ds_map_destroy(_data);
		scr_streak_clear();
        // Auto-login: stay on (or return to) the title screen; obj_main_menu
        // rebuilds its buttons on its own once it sees the player is logged in.
        if (room != rm_main_menu) room_goto(rm_main_menu);
		
		
    } else {
        if (file_exists("saved_login.ini")) {
            file_delete("saved_login.ini");
        }
		
        if (instance_exists(obj_login)) {
			obj_login.message_text = "session expired... please log in again";
	        obj_login.show_ui = true;
		}
		ds_map_destroy(_data);
		
    }
    exit;
}

