if (currentHP>hp){
	audio_play_sound(Boss_Damage,1,0)	
	currentHP=hp
	alarm[3] = game_get_speed(gamespeed_fps) * 1.8
}
else
	alarm[3] = game_get_speed(gamespeed_fps) * 0.1