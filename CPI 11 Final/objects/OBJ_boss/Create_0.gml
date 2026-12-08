gravity_strength = 0.5;
max_fall_speed = 12;
vsp = 0;

last_safe_block = noone;

last_grounded = 0;


dropping_through = false;
move_wrap(true,false,sprite_width)
fly_speed = -41.5


max_hp = 800;
hp = max_hp;
action=0

currentHP=hp
layer_depth(layer,-1)
image_xscale=-image_xscale

alarm[0] = game_get_speed(gamespeed_fps) * 2
alarm[3] = game_get_speed(gamespeed_fps) * 0.1

var bullet_hail = function() {
    
    instance_create_layer(bbox_left,y,"Projectile",OBJ_Boss_Bullet)
};

hail_time = time_source_create(time_source_game,2/12, time_source_units_seconds, bullet_hail, [], 6);

var fan_hail = function() {
    
    for(i=0;i<7;i++){
		instance_create_layer(bbox_left-sprite_width/2,y-sprite_height/2+sprite_height/2*i,"Projectile",OBJ_Boss_Bullet,
		{
			angle:-40+i*90/7,
		})
	}
	time_source_start(reload_time)
	
};

fan_hail_time = time_source_create(time_source_game,1, time_source_units_seconds, fan_hail, [], 2);


var reload = function() {
    
    audio_play_sound(Boss_Reload,1,0)
};

reload_time = time_source_create(time_source_game,1.5, time_source_units_seconds, reload, [], 1);
