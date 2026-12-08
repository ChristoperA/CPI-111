// Find the player
var player = collision_rectangle(x - detection_range, 0, x + detection_range, room_height, OBJ_player, false, true);

// Hover animation
hover_timer += 0.08;
var hover_offset = sin(hover_timer) * hover_amount;

// Follow the player horizontally
if (player != noone)
{
	show_debug_message("SS")
	updated_stay_x = false
	if (x < player.x - hover_range)
	{
	    image_xscale = abs(image_xscale);
		hover_right = 1;
		x += hover_right * move_speed;
		hovering = false;
	}
	else if (x > player.x + hover_range)
	{
	    image_xscale = -abs(image_xscale);
		hover_right = -1;
		x += hover_right * move_speed;
		hovering = false;
	}
	else {
		x += hover_right * hover_speed;	
		hovering = true;
	}
	
	
	
	if (diving) {
		y += dive_yspeed	
	}
	else if (diving_return) {
		y -= dive_yspeed
	}
	
	
	if (hovering && can_dive) {
		diving = true
		can_dive = false
		audio_play_sound(snd_bird_dive, 10, false)
	}
	else if (y >= player.y - (player.bbox_bottom - player.bbox_top)/2 && diving) {
		diving = false
		diving_return = true
	}
	else if (y <= max_y && diving_return) {
		diving_return = false	
		alarm[0] = game_get_speed(gamespeed_fps) * dive_cooldown;
	}
}
else {
	if (!updated_stay_x) {
		stay_x = x
		updated_stay_x = true
	}
	
	if (x < stay_x - hover_range)
	{
	    image_xscale = abs(image_xscale);
		hover_right = 1;
	}
	else if (x > stay_x + hover_range)
	{
	    image_xscale = -abs(image_xscale);
		hover_right = -1;
	}
	x += hover_right * hover_speed/2;	
}


if (!diving && !diving_return) {
	y = hover_start_y + hover_offset;
}

if (player != noone) {
	if (diving || diving_return) {
		sprite_index = SPR_bird_dive
	}
	else {
		sprite_index = SPR_bird_fly
	}
}
else {
	sprite_index = SPR_bird_fly_idle
}