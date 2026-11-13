walk_speed = 4;
jump_speed = 10;
gravity_strength = 0.5;
max_fall_speed = 12;

hsp = 0;
vsp = 0;


for step event:

var move_right = keyboard_check(vk_right) || keyboard_check(ord("D"));
var move_left = keyboard_check(vk_left) || keyboard_check(ord("A"));
var move = move_right - move_left;

hsp = move * walk_speed;

var grounded = place_meeting(x, y + 1, obj_solid);

if (grounded && keyboard_check_pressed(vk_space)) {
    vsp = -jump_speed;
}

vsp += gravity_strength;
vsp = min(vsp, max_fall_speed);

if (hsp != 0 && place_meeting(x + hsp, y, obj_solid)) {
    while (!place_meeting(x + sign(hsp), y, obj_solid)) {
        x += sign(hsp);
    }
    hsp = 0;
}

x += hsp;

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
    hsp = 0;
    vsp = 0;
}
