/// Compatibility entry point for callers of the original lesson builder
/// (obj_settings_menu still calls this). Levels now come from scr_setup_level.
function scr_setup_lesson() {
    scr_build_board();
}
