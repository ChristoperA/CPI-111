var victim = collision_rectangle(x - 22, y - 44, x + 22, y - 2,
                                  OBJ_player, false, true);
if (victim != noone) {
    victim.take_damage(1);
}
