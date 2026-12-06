attacking_now = false;
attack_phase = 0;
image_index = 0;
image_speed = 0;
alarm[1] = max(1, round(game_get_speed(gamespeed_fps) * max(0, attack_cooldown - attack_animation_length)));
