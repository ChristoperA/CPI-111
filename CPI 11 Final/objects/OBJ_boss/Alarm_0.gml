show_debug_message("hey")
alarm[1]=game_get_speed(gamespeed_fps) * hp/max_hp

if(hp/max_hp <=0.5){
	OBJ_game_controller.BossPhase=2
}

if (8<action<12){
	vsp=-15
	alarm[2]=game_get_speed(gamespeed_fps) * 1
}
if (OBJ_game_controller.BossPhase == 1)
{
	var die_roll = random_range(1,12)
}

else if (OBJ_game_controller.BossPhase == 2)
{
	var die_roll = random_range(1,12)
	//raise number to add two new attacks
}

die_roll=11
if(die_roll < 4)		//Bullet. In phase 2, it becomes a hail of bullets.
{
	if(OBJ_game_controller.BossPhase==2)
	{
		time_source_start(reload_time)
		time_source_start(hail_time);
	}
	else
		instance_create_layer(bbox_left,y,"Projectile",OBJ_Boss_Bullet)
	
}

else if(die_roll < 6)	//Fan of Bullet. In phase 2, it becomes a fanned hail of bullets.
{
	show_debug_message("Y-Bullet")
	if(OBJ_game_controller.BossPhase==2)
	{
		time_source_start(fan_hail_time);
	}
	else{
	
		for(i=0;i<5;i++){
			instance_create_layer(bbox_left-sprite_width/2,y-sprite_height/2+sprite_height/2*i,"Projectile",OBJ_Boss_Bullet,
			{
				angle:-45+i*90/5,
			})
		}
	}
}

else if (die_roll < 8) //Randomized Spawnning of barrels.
{
	var side = random_range(1,10)
	if (side <= 5)
	{
		instance_create_layer(1100, -200, "Projectile", OBJ_keg)
	}
	else if (side <= 10)
	{
		instance_create_layer(200, -200, "Projectile", OBJ_keg)
	}
}

else if (die_roll < 10)	//Moletov throw.
{
	
	
	if(OBJ_game_controller.BossPhase==2)
	{
		instance_create_layer(x, y, "Projectile", OBJ_molotov,{
		xvelocity:10
		})
		instance_create_layer(x, y, "Projectile", OBJ_molotov,{
		xvelocity:25
		})
	}
	else instance_create_layer(x, y, "Projectile", OBJ_molotov,{
		xvelocity:random_range(10,20)
	})
}


else if (die_roll < 12)
{
	
	
	if(OBJ_game_controller.BossPhase==2)
	{
		instance_create_layer(x, y, "Projectile", OBJ_dynamite,{
			xvelocity:10
		})
		instance_create_layer(x, y, "Projectile", OBJ_dynamite,{
			xvelocity:15
		})
		instance_create_layer(x, y, "Projectile", OBJ_dynamite,{
			xvelocity:20
		})
		instance_create_layer(x, y, "Projectile", OBJ_dynamite,{
			xvelocity:25
		})
		
	}
	else instance_create_layer(x, y, "Projectile", OBJ_dynamite,{
		xvelocity:random_range(10,20)
	})
}



alarm[0] = game_get_speed(gamespeed_fps) * 5