yvelocity += OBJ_game_controller.force_gravity

var pred_x = x + xvelocity
var pred_y = y + yvelocity

 if(!place_meeting(x,pred_y,OBJ_collider) && !place_meeting(x,pred_y,OBJ_ground))
 {
	 y += yvelocity
 }
 else 
 {
	pred_y = y	
 	can_jump = (yvelocity < 0) ? false : true
 	yvelocity = 0
 	in_air = false
 	is_falling = false
 	//is_jumping = false
 	on_ground = true
 }

if(yvelocity >= 0)
{
	is_falling = true
}

if (on_ground = true && x < 650 && first_touch = true)
	{
		image_xscale=-image_xscale
		xvelocity = 10
		first_touch = false
	}
	else if  (on_ground = true && x > 650 && first_touch = true)
	{
		xvelocity = -10
		first_touch = false
	}

 if(!place_meeting(pred_x,y,OBJ_collider))
 {
 	x += xvelocity
 }
 
 
if (place_meeting(pred_x,y,OBJ_collider) || (place_meeting(pred_x,y,OBJ_table)))
 {
	instance_create_layer(x, y, "Instances", OBJ_KegExplode)
	instance_create_layer(x, y, "Projectile", OBJ_beer)
	instance_destroy(self)
 }

