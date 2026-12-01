/// obj_concept_card - Create
// SCRUM-49: concept card shown before a level, also used for HINT pop-ups.
// GOT IT! (or Enter / Space) closes it. Everything is filled in by concept_card_show().

card   = { title: "", idea: "", tip: "", example: "", output: "" };
header = "NEW CONCEPT";
style  = "concept";   // "concept", "hint" or "check"
step   = 0;           // hints: which hint this is...
steps  = 0;           // ...out of how many

// Panel
px = 8;
py = 6;
pw = room_width  - 16;
ph = room_height - 12;

// GOT IT! button
btn_label = "GOT IT!";
btn_w = ui_button_width(btn_label) + 8;
btn_h = 16;
btn_x = (room_width - btn_w) / 2;
btn_y = py + ph - btn_h - 6;
hovered = false;

ignore_frames = 2;   // the click that opened the panel shouldn't close it at once
anim = 0;            // 0 -> 1 fade / slide in
