var steps = ceil(bullet_speed);
var dist = bullet_speed / steps;
repeat (steps) {
    x += lengthdir_x(dist, shot_angle);
    y += lengthdir_y(dist, shot_angle);
    if (collision_point(x, y, OBJ_ground, false, true) != noone) {
        instance_destroy();
        exit;
    }
    var player = collision_point(x, y, OBJ_player, false, true);
    if (player != noone) {
        player.take_damage(1)
    }
}
life -= delta_time / 1000000;
if (life <= 0 || x < -30 || x > room_width + 30 || y < -30 || y > room_height + 30) instance_destroy();
