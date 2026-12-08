if (collision_circle(x, y, collision_range, OBJ_player, false, true)) {
	if OBJ_player.hp < OBJ_player.max_hp {
		OBJ_player.hp += 1
		instance_destroy()
	}
}


if (!inbetween_cycles){
	
if (current_cyle == 0 || current_cyle == 5) {
	y -= float_distance
}
	
if (current_cyle == 2 || current_cyle == 3) {
	y += float_distance
}

inbetween_cycles = true
current_cyle += 1
if (current_cyle == 6) {
	current_cyle = 0
}
alarm[0] = game_get_speed(gamespeed_fps) * float_time
}