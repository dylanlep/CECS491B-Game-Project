/// UI FONT: bitmap Press Start 2P, shared by desktop, mobile, and HTML5/WebGL.
/// Frame 0 is space, followed by ASCII 33-126. All glyphs use an 8px cell.
/// The artwork is baked into spr_ui_font_bitmap, with no system font dependency.
function scr_ui_font() {
    static ui_font = -1;
    if (ui_font == -1) {
        var character_map = "";
        for (var code = 32; code <= 126; code++) {
            character_map += chr(code);
        }
        ui_font = font_add_sprite_ext(spr_ui_font_bitmap, character_map, false, 0);
    }
    return ui_font;
}
