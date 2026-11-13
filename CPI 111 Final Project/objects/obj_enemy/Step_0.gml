if moving_right {
	move = 1
}
else {
	move = -1
}

if (walk_speed !=0 && place_meeting(x + walk_speed * move, y-1, obj_solid)) {
    move = -move
	moving_right = !moving_right
}

//detection logic

if (collision_rectangle(x - detection_radius, bbox_bottom, x + detection_radius, bbox_top - detection_radius/2, obj_player, false, true)) {
	attack_phase = 1
	walk_speed = 0
}
else if (attack_phase == 1)
{
	attack_phase = 0
	image_speed = 1
	walk_speed = default_walk_speed
}


x += walk_speed * move

vsp += gravity_strength;
vsp = min(vsp, max_fall_speed);

if (vsp != 0 && place_meeting(x, y + vsp, obj_solid)) {
    while (!place_meeting(x, y + sign(vsp), obj_solid)) {
        y += sign(vsp);
    }
    vsp = 0;
}

y += vsp;

if (y > room_height + 60) {
    x = 72;
    y = 468;
    vsp = 0;
}