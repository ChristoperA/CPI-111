

var player = collision_rectangle(x - detection_range, 0, x + detection_range, room_height, OBJ_player, false, true);

walk_speed = (player != noone) ? found_speed : roaming_speed

var next_x = x + walk_speed * moving_right;
var edge_x = next_x + moving_right * 27;
var edge_y = y + abs(sprite_height/2);
var wall_ahead = place_meeting(next_x, y, OBJ_solid);
var standing = place_meeting(x, y + 2, OBJ_solid);
var edge_ahead = standing && collision_point(edge_x, edge_y, OBJ_solid, false, true) == noone;

show_debug_message(edge_ahead)
if (player != noone) {
	moving_right = (player.x > x) ? 1 : -1
	image_xscale = moving_right * abs(image_xscale)
    if (wall_ahead || edge_ahead) {
		can_shoot_move = true
    } 
	else if (player.x < x + walk_speed && player.x > x - walk_speed) {
		can_shoot_move = true	
	}
	else {
        x = next_x;
		can_shoot_move = false
    }

}
else {
	can_shoot_move = false
    if (wall_ahead || edge_ahead) {
        moving_right = -moving_right;
    } 
	else {
		if next_x > x {
			image_xscale = abs(image_xscale)
		}
		else {
			image_xscale = -abs(image_xscale)
		}
        x = next_x;
    }	
}
vsp = 1
if (place_meeting(x, y + 1, OBJ_solid)) {
    while (!place_meeting(x, y + 1, OBJ_solid)) {
        y += 1;
    }
    vsp = 0;
}
y += vsp;

if (can_shoot_move && can_shoot_cd && player!= noone) {
	can_shoot_cd = false
	shooting = true
	alarm[0] = game_get_speed(gamespeed_fps) * shot_cooldown
	alarm[1] = game_get_speed(gamespeed_fps) * shot_animation_time
	audio_play_sound(snd_shooter_shoot, 10, false)
}

if (player == noone || !can_shoot_move) {
	sprite_index = SPR_shooter_run
}
else if (shooting) {
	sprite_index = SPR_shooter_shoot
}
else {
	sprite_index = SPR_shooter_idle
}