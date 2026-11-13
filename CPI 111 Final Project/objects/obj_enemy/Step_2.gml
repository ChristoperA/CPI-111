if moving_right {
	image_xscale = 1
}
else {
	image_xscale = -1
}


if (attack_phase == 0) {
	sprite_index = spr_scorpion_walk
}
else if (attack_phase == 1 && can_attack) {
	sprite_index = spr_scorpion_attack
	can_attack = false
	alarm[0] = game_get_speed(gamespeed_fps) //time for animatio to end
}

