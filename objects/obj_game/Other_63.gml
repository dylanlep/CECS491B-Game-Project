/// obj_game - Async Dialog
// Answer to the pause menu's QUIT confirmation (show_question_async in the Step event).

var _id     = async_load[? "id"];
var _status = async_load[? "status"];

if (_id == quit_confirm_id) {
    quit_confirm_id = -1;

    if (_status) {
        // "Yes": back to the level-select map on the same language and level
        global.selected_language = current_lesson;
        global.selected_level    = current_level;
        global.map_output        = "";
        room_goto(rm_minimap_levelselect);
    }
    // "No": nothing to do, the pause menu stays open
}
