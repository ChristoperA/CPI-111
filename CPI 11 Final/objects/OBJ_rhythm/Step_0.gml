var dt = delta_time / 1000000;
song_clock += dt;

if (keyboard_check_pressed(ord("R"))) {
    if (music_id != -1) audio_stop_sound(music_id);
    music_id = audio_play_sound(snd_test_song, 10, true);
    if (music_id != -1) audio_sound_gain(music_id, music_volume, 0);
    song_clock = 0;
    last_song_time = -1;
    last_hit_beat = -1;
    last_hit_grade = 0;
    resync_timers();
}

var offset_changed = false;
if (keyboard_check_pressed(ord("["))) {
    beat_offset -= 0.01;
    offset_changed = true;
}
if (keyboard_check_pressed(ord("]"))) {
    beat_offset += 0.01;
    offset_changed = true;
}
if (offset_changed) resync_timers();

var t = get_song_time();
if (last_song_time >= 0 && t < last_song_time - 0.25) {
    last_hit_beat = -1;
    last_hit_grade = 0;
    resync_timers();
}
last_song_time = t;

if (music_id != -1 && audio_is_playing(music_id)) {
    var position = audio_sound_get_track_position(music_id);
    if (position > 0.01) song_clock = position;
}
