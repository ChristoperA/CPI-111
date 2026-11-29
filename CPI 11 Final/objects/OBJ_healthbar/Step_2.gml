if (!instance_exists(OBJ_player)) exit;
var current_hp = OBJ_player.hp;
if (current_hp >= 3) sprite_index = SPR_healthfull;
else if (current_hp == 2) sprite_index = SPR_health2;
else if (current_hp == 1) sprite_index = SPR_health1;
else sprite_index = SPR_health0;
