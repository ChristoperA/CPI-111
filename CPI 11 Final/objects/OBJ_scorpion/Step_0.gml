var target = instance_nearest(x, y, OBJ_player);
var target_found = target != noone;
var dx = 0;
var dy = 0;
var target_distance = 99999;

if (target_found) {
    target_found = instance_exists(target) && target.hp > 0;
}

if (target_found) {
    dx = target.x - x;
    dy = (target.y - 24) - y;
    target_distance = point_distance(x, y, target.x, target.y - 24);
}

if (chasing_player) {
    if (!target_found || target_distance > lose_chase_radius || abs(dy) > detection_height * 1.5) {
        chasing_player = false;
    }
} else if (target_found && target_distance <= detection_radius && abs(dy) <= detection_height) {
    chasing_player = true;
}

attack_phase = 0;
walk_speed = default_walk_speed;

if (chasing_player) {
    if (abs(dx) > 3) {
        moving_right = dx > 0;
    }

    if (abs(dx) <= attack_radius && abs(dy) <= attack_height) {
        attack_phase = 1;
        walk_speed = 0;
    } else {
        walk_speed = chase_speed;
    }
}

if (attacking_now) {
    walk_speed = 0;
}

move = (moving_right ? 1 : -1);

if (walk_speed > 0) {
    var next_x = x + walk_speed * move;
    var edge_x = next_x + move * 27;
    var edge_y = y + 32;
    var wall_ahead = place_meeting(next_x, y, OBJ_solid);
    var standing = place_meeting(x, y + 2, OBJ_solid);
    var edge_ahead = standing && collision_point(edge_x, edge_y, OBJ_solid, false, true) == noone;

    if (wall_ahead || edge_ahead) {
        if (!chasing_player) {
            moving_right = !moving_right;
        }
    } else {
        x = next_x;
    }
}

vsp = min(vsp + gravity_strength, max_fall_speed);

if (vsp != 0 && place_meeting(x, y + vsp, OBJ_solid)) {
    while (!place_meeting(x, y + sign(vsp), OBJ_solid)) {
        y += sign(vsp);
    }
    vsp = 0;
}
y += vsp;

if (y > room_height + 60) {
    instance_destroy();
}
