/// Initialize title screen
volume_level = 0.7;
settings_open = false;
slider_dragging = false;

// Button positions
button_left = 490;
button_right = 790;
button_height = 55;

start_top = 300;
settings_top = 380;
quit_top = 460;

// Apply starting volume
audio_master_gain(volume_level);
audio_play_sound(snd_title, 10, true)

font_enable_effects(fn_Popup_large, true, {
    outlineEnable: true,
    outlineDistance: 2,
    outlineColour: c_black
});