var dt = min(delta_time / 1000000, 0.05);
hurt_timer = max(0, hurt_timer - dt);
shot_result_timer = max(0, shot_result_timer - dt);
grade_popup_timer = max(0, grade_popup_timer - dt);

if (death_timer >= 0) {
    death_timer -= dt;
	audio_stop_sound(snd_level1)
	audio_stop_sound(snd_level2)
	audio_stop_sound(snd_boss)
	audio_stop_sound(snd_scorpion_attack)
	audio_stop_sound(snd_shooter_shoot)
	audio_stop_sound(snd_bird_dive)
    if (death_timer <= 0) room_restart();
    exit;
}

if (mouse_check_button_pressed(mb_left) && !lasso_active) {
    var anchor = collision_point(mouse_x, mouse_y, OBJ_grabbable, false, true);
    if (anchor != noone && point_distance(x, y, anchor.x, anchor.y) <= lasso_range) {
        lasso_target = anchor;
        lasso_active = true;
        hsp = 0;
        vsp = 0;
        shoot_anim_timer = 0;
        facing = (anchor.x < x) ? -1 : 1;
    } else {
        facing = (mouse_x < x) ? -1 : 1;
        var muzzle_x = x + facing * 19;
        var muzzle_y = y - 30;
        var aim = point_direction(muzzle_x, muzzle_y, mouse_x, mouse_y);

        var rhythm = instance_find(OBJ_rhythm, 0);
        var grade = 0;
        if (rhythm != noone) grade = rhythm.judge_shot();

        var bullet = instance_create_layer(
            muzzle_x + lengthdir_x(12, aim),
            muzzle_y + lengthdir_y(12, aim),
            "Instances", OBJ_bullet
        );
        bullet.shot_angle = aim;
        bullet.damage = (grade == 2) ? 10 : ((grade == 1) ? 5 : 1);

        shoot_anim_timer = shoot_anim_length;
        grade_popup = grade;
        grade_popup_timer = (grade > 0) ? grade_popup_duration : 0;
        shot_result = (grade == 2) ? "PERFECT! 10 DAMAGE" : ((grade == 1) ? "GOOD! 5 DAMAGE" : "MISS: 1 DAMAGE");
        shot_result_timer = 0.60;

        sprite_index = (facing < 0) ? SPR_cowboy_shoot_left : SPR_cowboy_shoot_right;
        image_index = 0;
        image_speed = 1;
    }
}

if (lasso_active) {
    if (!instance_exists(lasso_target)) {
        lasso_active = false;
        lasso_target = noone;
        vsp = 0;
    } else {
        var dx = lasso_target.x - x;
        var dy = lasso_target.y - y;
        var distance = point_distance(x, y, lasso_target.x, lasso_target.y);
        var travel = lasso_pull_speed * dt;
        facing = (dx < 0) ? -1 : 1;

        if (distance <= max(lasso_reach_radius, travel)) {
            x = lasso_target.x;
            y = lasso_target.y;
            lasso_active = false;
            lasso_target = noone;
            hsp = 0;
            vsp = 0;
        } else {
            x += dx / distance * travel;
            y += dy / distance * travel;
        }
    }
} 
else {

    var right_down = keyboard_check(vk_right) || keyboard_check(ord("D"));
    var left_down = keyboard_check(vk_left) || keyboard_check(ord("A"));
	var down_down = keyboard_check(vk_down) || keyboard_check(ord("S"));
    var move = right_down - left_down;
    hsp = move * walk_speed;
    if (move != 0 && shoot_anim_timer <= 0) facing = sign(move);

	if down_down {
		dropping_through = true
	}

    var grounded = instance_place(x, y + 1, OBJ_solid);
	if (grounded != noone) {
		if (grounded.object_index == OBJ_oneway && down_down) {
			last_grounded += 1	
			grounded = noone
		}
		else {
			last_grounded = 0
			current_block = instance_position(x, y+1, OBJ_solid)
			if (current_block != noone) {
				last_safe_block = current_block
			}
		}
	}
	else {
		last_grounded += 1	
	}
	
    if (keyboard_check_pressed(vk_space) && (grounded || last_grounded <= coyote_jump_frames) && (times_jumped < 1)) {
        vsp = -jump_speed;
		times_jumped = 1
    }


    if (hsp != 0 && place_meeting(x + hsp, y, OBJ_ground)) {
        while (!place_meeting(x + sign(hsp), y, OBJ_ground)) x += sign(hsp);
        hsp = 0;
    }
    x += hsp;

	on_ground = place_meeting(x, y + 1, OBJ_ground);
	vsp = min(vsp + gravity_strength, max_fall_speed);

	if (on_ground && vsp > 0) {
	    vsp = 0;
	}
    if (vsp != 0 && place_meeting(x, y + vsp, OBJ_solid)) {
		var vertical_block = instance_place(x, y + vsp, OBJ_solid);
		if (vertical_block.object_index == OBJ_oneway) {
	        if (vsp > 0 && !dropping_through && y <= vertical_block.bbox_top + 1) {
				if y < vertical_block.y {
		            while (!place_meeting(x, y + 1, OBJ_oneway) && place_meeting(x, y + sign(vsp), OBJ_solid)) {
		                y += sign(vsp);
		            }
					vsp = 0;
				}
			}
			else if place_meeting(x, y + vsp, OBJ_ground){
				while (!place_meeting(x, y + sign(vsp), OBJ_solid)) {
		                y += sign(vsp);
		            }
					vsp = 0;
			}
	    } 
		else {
	        while (!place_meeting(x, y + sign(vsp), OBJ_solid)) y += sign(vsp);
	        vsp = 0;
			}
	    }
	if (vsp == 0 && !instance_place(x, y, OBJ_oneway)){
		times_jumped = 0
	}
    y += vsp;
	if (!place_meeting(x, y, OBJ_oneway)) {
	    dropping_through = false;
	}
    if (y > room_height + 60) {
        x = last_safe_block.x + (last_safe_block.bbox_right - last_safe_block.bbox_left)/2;
        y = last_safe_block.y;
		take_damage(1)
        hsp = 0;
        vsp = 0;
    }
}

if (shoot_anim_timer > 0) shoot_anim_timer = max(0, shoot_anim_timer - dt);

var desired_sprite;
if (shoot_anim_timer > 0) {
    desired_sprite = (facing < 0) ? SPR_cowboy_shoot_left : SPR_cowboy_shoot_right;
} else if (abs(hsp) > 0) {
    desired_sprite = (facing < 0) ? SPR_cowboy_walk_left : SPR_cowboy_walk_right;
}
else {
	desired_sprite = (facing < 0) ? SPR_cowboy_idle_right : SPR_cowboy_idle_left_1;	
}
if (sprite_index != desired_sprite) {
    sprite_index = desired_sprite;
    image_index = 0;
}
if (shoot_anim_timer > 0 || lasso_active || abs(hsp) > 0) {
    image_speed = 1;
} else {
    image_speed = 0;
    image_index = 0;
}