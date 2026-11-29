/// obj_display - Create
base_w  = 256;   // your room size
base_h  = 240;
pixel_perfect = false;  // true = whole-number scaling only (sharper pixels, bigger black bars)

last_bw = -1;
last_bh = -1;

function display_fit() {
    var _bw = browser_width;
    var _bh = browser_height;

    var _s = min(_bw / base_w, _bh / base_h);
    if (pixel_perfect) _s = max(1, floor(_s));

    var _w = floor(base_w * _s);
    var _h = floor(base_h * _s);

    window_set_size(_w, _h);
    surface_resize(application_surface, _w, _h);

    // Keep view 0 drawing to the full new size
    view_set_wport(0, _w);
    view_set_hport(0, _h);

    // Keep Draw GUI coordinates in 256x240 so your UI code doesn't change
    display_set_gui_size(base_w, base_h);

    window_center();
}

display_fit();