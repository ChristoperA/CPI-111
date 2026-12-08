
draw_set_color(c_white);

// Title
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_font(fn_Popup_large)
draw_text(640, 170, "Harmony High-Jinx");
draw_set_font(fn_Popup)
// Main menu buttons
if (!settings_open)
{
    // Start
    draw_set_color(make_color_rgb(45, 115, 200));
    draw_rectangle(490, 300, 790, 355, false);
    draw_set_color(c_white);
    draw_text(640, 327, "START GAME");

    // Settings
    draw_set_color(make_color_rgb(65, 80, 110));
    draw_rectangle(490, 380, 790, 435, false);
    draw_set_color(c_white);
    draw_text(640, 407, "SETTINGS");

    // Quit
    draw_set_color(make_color_rgb(160, 55, 65));
    draw_rectangle(490, 460, 790, 515, false);
    draw_set_color(c_white);
    draw_text(640, 487, "QUIT GAME");
}
else
{
    // Settings panel
    draw_set_color(make_color_rgb(35, 45, 70));
    draw_rectangle(380, 300, 900, 580, false);

    draw_set_color(c_white);
    draw_text(640, 350, "SETTINGS");
    draw_text(640, 395, "MASTER VOLUME");

    // Slider background
    draw_set_color(c_gray);
    draw_rectangle(440, 430, 840, 450, false);

    // Filled volume level
    draw_set_color(make_color_rgb(60, 190, 130));
    draw_rectangle(
        440, 430,
        440 + 400 * volume_level, 450,
        false
    );

    // Slider handle
    draw_set_color(c_white);
    draw_circle(440 + 400 * volume_level, 440, 10, false);

    // Volume percentage
    draw_set_color(c_white);
    draw_text(640, 475,
        string(round(volume_level * 100)) + "%");

    // Back button
    draw_set_color(make_color_rgb(65, 80, 110));
    draw_rectangle(540, 510, 740, 565, false);
    draw_set_color(c_white);
    draw_text(640, 537, "BACK");
}

// Reset drawing alignment
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);