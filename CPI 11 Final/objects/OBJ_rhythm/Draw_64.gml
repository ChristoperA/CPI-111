var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();

var board_x = gui_w * 0.5 - 11;
var board_y = gui_h - 128;
var target_x = board_x - 128;
var target_y = board_y;

draw_sprite(SPR_rhythmbar, 0, board_x, board_y);
draw_sprite(SPR_clicknow, 0, target_x, target_y);

var t = get_song_time();
var first = max(0, ceil((t - 0.42 - beat_offset) / beat_length));
var last = max(first, floor((t + lead_time - beat_offset) / beat_length));

for (var index = first; index <= last && index < first + 16; index++) {
    var note_time = beat_offset + index * beat_length;
    var heart_x = target_x + (note_time - t) * pixels_per_second;
    var hit = (index == last_hit_beat);
    var sprite = hit ? SPR_beathit : SPR_beat;
    var scale = hit ? 0.85 : 0.72;
    var tint = (hit && last_hit_grade == 1) ? make_color_rgb(255, 214, 125) : c_white;
    draw_sprite_ext(sprite, 0, heart_x, target_y, scale, scale, 0, tint, 1);
}
