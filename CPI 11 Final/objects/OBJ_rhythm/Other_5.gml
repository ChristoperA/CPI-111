if (music_id != -1) audio_stop_sound(music_id);
time_source_destroy(sync_timer);
time_source_destroy(beats);
time_source_destroy(good_Half1);
time_source_destroy(perfect_Half1);
time_source_destroy(perfect_Half2);
time_source_destroy(good_Half2);
