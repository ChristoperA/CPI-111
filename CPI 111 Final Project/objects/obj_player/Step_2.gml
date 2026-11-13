if (facing_right) {
	if (idle) {
		sprite_index = spr_player_idle_right
	}
	else {
		sprite_index = spr_player_walk_right
	}
}
else {
	if (idle) {
		sprite_index = spr_player_idle_left
	}
	else {
		sprite_index = spr_player_walk_left
	}
}