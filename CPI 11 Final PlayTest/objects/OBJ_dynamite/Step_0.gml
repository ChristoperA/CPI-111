if(!on_ground){
	image_angle += 30
	}
yvelocity += OBJ_game_controller.force_gravity

if(!on_ground){
	var pred_x = x + xvelocity
	var pred_y = y + yvelocity

	 if(!place_meeting(x,pred_y,OBJ_collider) && !place_meeting(x,pred_y,OBJ_ground))
	 {
		 y += yvelocity
	 }
	 else 
	 {
		 pred_y = y
		 
	
	 	y = pred_y - sign(yvelocity)
	
	 	can_jump = (yvelocity < 0) ? false : true
	 	yvelocity = 0
	 	in_air = false
	 	is_falling = false
	 	is_jumping = false
	 	on_ground = true
	
	 }



	if(yvelocity >= 0)
	{
		is_falling = true
	}

	if(bbox_bottom >= room_height)
	{
		y = room_height - mid_height
		yvelocity = 0
		can_jump = true
		in_air = false
		is_falling = false
		is_jumping = false
		on_ground = true	
		xvelocity = 0	
	}

	 if(!place_meeting(pred_x,y,OBJ_collider))
	 {
	 	x += xvelocity
	 }
	 else
	 {
	 	pred_x = x
	 	while(!place_meeting(pred_x,y,OBJ_collider))
	 	{
	 		pred_x += sign(xvelocity)
	 	}
	
	 	x = pred_x - sign(xvelocity)
	 }

	if((bbox_right >= room_width) || (bbox_left <= 0))
	{
		xvelocity = -xvelocity
	}
}
if(on_ground){
	
	RedCircle = true
	speed=0
}