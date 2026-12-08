walk_speed = 5;
jump_speed = 15;
gravity_strength = 0.5;
max_fall_speed = 12;
hsp = 0;
vsp = 0;
spawn_x = 140;
spawn_y = 606;

times_jumped = 0

last_safe_block = noone;

last_grounded = 0;
coyote_jump_frames = 10;

max_hp = 3;
hp = max_hp;
beer = false;
lasso = true;

hurt_timer = 0;
hurt_invulnerability = 0.75;
death_timer = -1;
shot_result = "";
shot_result_timer = 0;
grade_popup = 0;
grade_popup_timer = 0;
grade_popup_duration = 0.70;

mask_index = SPR_cowboy_collision;
sprite_index = SPR_cowboy_walk_right;
image_speed = 0;
image_index = 0;
facing = 1;
shoot_anim_timer = 0;
shoot_anim_length = 0.28;

lasso_range = 360
lasso_active = false;
lasso_target = noone;
lasso_pull_speed = 860;
lasso_reach_radius = 7;

take_damage = function(_amount) {
    if (hp <= 0 || hurt_timer > 0) return;
    hp = max(0, hp - _amount);
    hurt_timer = hurt_invulnerability;
	audio_play_sound(snd_damage, 10, false)
    if (hp <= 0) {
        death_timer = 1.0;
		sprite_index = (facing < 0) ? SPR_cowboy_idle_right : SPR_cowboy_idle_left_1;	
        lasso_active = false;
        lasso_target = noone;
		audio_stop_sound(snd_level1)
		audio_stop_sound(snd_level2)
		audio_stop_sound(snd_boss)
		audio_play_sound(snd_die, 10, false)
    }
};
window_set_cursor(cr_none);

dropping_through = false;

show_lasso_range = false