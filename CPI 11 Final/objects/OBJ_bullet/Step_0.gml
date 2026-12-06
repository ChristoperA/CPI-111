var steps = ceil(bullet_speed);
var dist = bullet_speed / steps;
repeat (steps) {
    x += lengthdir_x(dist, shot_angle);
    y += lengthdir_y(dist, shot_angle);
    if (collision_point(x, y, OBJ_solid, false, true) != noone) {
        instance_destroy();
        exit;
    }
    var enemy = collision_point(x, y, OBJ_scorpion, false, true);
    if (enemy != noone) {
        enemy.hp = max(0, enemy.hp - damage);
        if (enemy.hp <= 0) with (enemy) instance_destroy();
        instance_destroy();
        exit;
    }
}
life -= delta_time / 1000000;
if (life <= 0 || x < -30 || x > room_width + 30 || y < -30 || y > room_height + 30) instance_destroy();
