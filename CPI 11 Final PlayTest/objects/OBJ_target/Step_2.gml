x = mouse_x;
y = mouse_y;

var player = instance_find(OBJ_player, 0);


if (collision_point(mouse_x, mouse_y, OBJ_grabbable, false, true) != noone && point_distance(player.x, player.y, mouse_x, mouse_y) <= player.lasso_range) {
    sprite_index = SPR_targetwhip;
} else {
    sprite_index = SPR_targetgun;
}
