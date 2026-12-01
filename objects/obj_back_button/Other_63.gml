///obj_back_button - Async Dialog

var _id = async_load[? "id"];
var _status = async_load[? "status"];

if (_id == back_confirm_id) {
    
    if (_status) {
        // Return to the level-select map on the same language and level
        if (instance_exists(obj_game)) {
            global.selected_language = obj_game.current_lesson;
            global.selected_level    = obj_game.current_level;
        }
        global.map_output = "";
        room_goto(rm_minimap_levelselect);
    }
    
    back_confirm_id = -1;
}

