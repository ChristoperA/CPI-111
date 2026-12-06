image_xscale = (moving_right ? 1 : -1) * scorpion_scale;
if (attacking_now) {
	show_debug_message("SS")
	show_debug_message(sprite_index)
	show_debug_message(image_index)

    if (!attack_hit_done && image_index >= 1) {
        var hit_player = collision_rectangle(x - 55, y - 48, x + 55, y + 32, OBJ_player, false, true);
        if (hit_player != noone && hit_player.hp > 0) {
            hit_player.take_damage(contact_damage);
        }
        attack_hit_done = true;
    }
} 
else {
    if (sprite_index != SPR_cpi_scorpion_walk) {
        sprite_index = SPR_cpi_scorpion_walk;
        image_index = 0;
    }
    image_speed = 1;

    if (attack_phase == 1 && can_attack) {
        attacking_now = true;
        can_attack = false;
        attack_hit_done = false;
        sprite_index = SPR_cpi_scorpion_attack;
        image_index = 0;
        alarm[0] = max(1, round(game_get_speed(gamespeed_fps) * attack_animation_length));
    }
}
