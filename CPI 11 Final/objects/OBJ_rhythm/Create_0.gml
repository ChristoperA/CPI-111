bpm = 121;
beat_offset = 0.406;
perfect_window = 0.10;
good_window = 0.20;
hit_window = perfect_window;
music_volume = 0.50;

beat_length = time_bpm_to_seconds(bpm);
lead_time = 2.15;
pixels_per_second = 160;

song_clock = 0;
last_song_time = -1;
last_hit_beat = -1;
last_hit_grade = 0;
music_id = audio_play_sound(snd_test_song, 10, true);
if (music_id != -1) audio_sound_gain(music_id, music_volume, 0);

get_song_time = function() {
    if (music_id != -1 && audio_is_playing(music_id)) {
        var position = audio_sound_get_track_position(music_id);
        if (position > 0.01) return position;
    }
    return song_clock;
};

good_start = function() {
    time_source_start(good_Half1);
};

perfect_start = function() {
    time_source_start(perfect_Half1);
};

metronome = function() {
    time_source_start(perfect_Half2);
    time_source_start(beats);
};

perfect_end = function() {
    time_source_start(good_Half2);
};

good_end = function() {
};

beats = time_source_create(time_source_game, max(0.001, beat_length - good_window), time_source_units_seconds, good_start, [], 1);
good_Half1 = time_source_create(time_source_game, good_window - perfect_window, time_source_units_seconds, perfect_start, [], 1);
perfect_Half1 = time_source_create(time_source_game, perfect_window, time_source_units_seconds, metronome, [], 1);
perfect_Half2 = time_source_create(time_source_game, perfect_window, time_source_units_seconds, perfect_end, [], 1);
good_Half2 = time_source_create(time_source_game, good_window - perfect_window, time_source_units_seconds, good_end, [], 1);
sync_timer = time_source_create(time_source_game, 0.001, time_source_units_seconds, good_start, [], 1);

resync_timers = function() {
    time_source_stop(sync_timer);
    time_source_stop(beats);
    time_source_stop(good_Half1);
    time_source_stop(perfect_Half1);
    time_source_stop(perfect_Half2);
    time_source_stop(good_Half2);

    var t = get_song_time();
    var next_start = beat_offset - good_window;
    if (next_start <= t) {
        next_start += (floor((t - next_start) / beat_length) + 1) * beat_length;
    }
    var delay = max(0.001, next_start - t);
    time_source_reconfigure(sync_timer, delay, time_source_units_seconds, good_start, [], 1);
    time_source_start(sync_timer);
};

judge_shot = function() {
    var t = get_song_time();
    var index = round((t - beat_offset) / beat_length);
    if (index < 0) return 0;

    var error = abs(t - (beat_offset + index * beat_length));
    var timer_perfect = time_source_get_state(perfect_Half1) == time_source_state_active
        || time_source_get_state(perfect_Half2) == time_source_state_active;
    var timer_good = time_source_get_state(good_Half1) == time_source_state_active
        || time_source_get_state(good_Half2) == time_source_state_active;

    var grade = 0;
    if (timer_perfect && error <= perfect_window) grade = 2;
    else if (timer_good && error > perfect_window && error <= good_window) grade = 1;
    else if (error <= perfect_window) grade = 2;
    else if (error <= good_window) grade = 1;

    if (grade > 0) {
        last_hit_beat = index;
        last_hit_grade = grade;
    }
    return grade;
};

resync_timers();
