x = mouse_x;
y = mouse_y;
if (collision_point(mouse_x, mouse_y, OBJ_grabbable, false, true) != noone) {
    sprite_index = SPR_targetwhip;
} else {
    sprite_index = SPR_targetgun;
}
