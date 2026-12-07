

var player = collision_rectangle(x - detection_range, 0, x + detection_range, room_height, OBJ_player, false, true);

walk_speed = (player != noone) ? found_speed : roaming_speed

var next_x = x + walk_speed * moving_right;
var edge_x = next_x + moving_right * 54;
var edge_y = y + 64;
var wall_ahead = place_meeting(next_x, y, OBJ_solid);
var standing = place_meeting(x, y + 2, OBJ_solid);
var edge_ahead = standing && collision_point(edge_x, edge_y, OBJ_solid, false, true) == noone;


if (player != noone) {
	show_debug_message(x)
	show_debug_message(player.x)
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
    if (wall_ahead || edge_ahead) {
        moving_right = !moving_right;
		image_xscale = -abs(image_xscale)
    } else {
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

if (can_shoot_move && can_shoot_cd) {
	can_shoot_cd = false
	alarm[0] = game_get_speed(gamespeed_fps) * shot_cooldown
	var create_x = (moving_right) ? bbox_right : bbox_left
	instance_create_layer(create_x, y, "Instances", OBJ_bullet_enemy)
}
