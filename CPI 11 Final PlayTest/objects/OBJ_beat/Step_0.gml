var rhythm = instance_find(OBJ_rhythm, 0);
if (rhythm == noone) {
    instance_destroy();
    exit;
}

var t = rhythm.get_song_time();
if (t < 0 || t - beat_time > 0.42) {
    instance_destroy();
    exit;
}

x = rhythm.target_x + (beat_time - t) * rhythm.pixels_per_second;
y = rhythm.target_y;

sprite_index = hit ? SPR_beathit : SPR_beat;

if (hit) {
    image_xscale = max(0.72, image_xscale - 0.025);
    image_yscale = max(0.72, image_yscale - 0.025);
}
