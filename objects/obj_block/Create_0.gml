/// obj_block - Create Event

word_text     = "word";
block_width   = 60;
block_height  = 20;
home_x        = x;
home_y        = y;
current_slot  = -1;
correct_index = 0;

token_category = "identifier"; // overwritten right after spawn
base_color     = c_white;      // overwritten right after spawn

dragging   = false;
drag_off_x = 0;
drag_off_y = 0;
drag_from_slot = -1;   // SCRUM-58: slot this block was picked up from (-1 = bank)
pickup_x    = 0;       // where the pointer was when the block was picked up
pickup_y    = 0;
drag_moved  = false;   // true once the pointer moves 4+ px (a real drag)
click_carry = false;   // click without dragging = block stays attached until next click

// MAGNET VISUALS: separate from logical block positions used by the existing controls.
magnet_draw_x = x;
magnet_draw_y = y;

// ---------- Hover bounce ----------
is_hovered    = false;
display_scale = 1;
hover_scale   = 1.15;
hover_ease    = 0.25;

// ---------- Pixel border ----------
border_thickness = 2;

depth = 0;