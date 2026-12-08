var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();

var board_x = gui_w * 0.5 - 11;
var board_y = gui_h - 60;
var target_x = board_x - 128;
var target_y = board_y - 23;

draw_sprite(SPR_rhythmbar, 0, board_x, board_y);
draw_sprite(SPR_clicknow, 0, target_x, target_y);

var t = sync_chart();
var first = lower_bound(t - 0.42);
var last = lower_bound(t + lead_time);
for (var index = first; index < last; index++) {
    var note_time = chart_times[index] + beat_offset;
    var heart_x = target_x + (note_time - t) * pixels_per_second;
    var hit = chart_grades[index] > 0;
    var sprite = hit ? SPR_beathit : SPR_beat;
    var scale = hit ? 0.85 : 0.72;
    var tint = (hit && chart_grades[index] == 1) ? make_color_rgb(255, 214, 125) : c_white;
    draw_sprite_ext(sprite, 0, heart_x, target_y, scale, scale, 0, tint, 1);
}
