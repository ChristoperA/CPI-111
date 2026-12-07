if (music_id == -1 || !audio_is_playing(music_id)) {
    select_track(current_track);
}
sync_chart();
