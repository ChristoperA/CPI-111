/// Get mouse position in GUI coordinates
var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);

var clicked = mouse_check_button_pressed(mb_left);
var held = mouse_check_button(mb_left);

// Start button
if (!settings_open && clicked)
{
    if (mx >= button_left && mx <= button_right
    && my >= start_top && my <= start_top + button_height)
    {
		audio_stop_all()
        room_goto(Level_1);
    }

    // Settings button
    if (mx >= button_left && mx <= button_right
    && my >= settings_top && my <= settings_top + button_height)
    {
        settings_open = true;
    }

    // Quit button
    if (mx >= button_left && mx <= button_right
    && my >= quit_top && my <= quit_top + button_height)
    {
        game_end();
    }
}

// Settings controls
if (settings_open)
{
    // Close settings
    if (clicked
    && mx >= 540 && mx <= 740
    && my >= 510 && my <= 565)
    {
        settings_open = false;
        slider_dragging = false;
    }

    // Volume slider
    if (clicked
    && mx >= 440 && mx <= 840
    && my >= 420 && my <= 460)
    {
        slider_dragging = true;
    }

    if (slider_dragging && held)
    {
        volume_level = clamp((mx - 440) / 400, 0, 1);
        audio_master_gain(volume_level);
    }

    if (!held)
    {
        slider_dragging = false;
    }
}