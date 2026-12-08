

if action > 12 {
		dropping_through = true
	}
if (8<action<=12 && vsp<0){
	x=x+fly_speed
}
var grounded = instance_place(x, y + 1, OBJ_Boss_Solid);
if (grounded != noone) {
		if (grounded.object_index == OBJ_Boss_oneway && action>12) {
			last_grounded += 1	
			grounded = noone
		}
		else {
			last_grounded = 0
			current_block = instance_position(x, y+1, OBJ_Boss_Solid)
			if (current_block != noone) {
				last_safe_block = current_block
			}
		}
	}
	else {
		last_grounded += 1	
	}
	
	vsp = min(vsp + gravity_strength, max_fall_speed);
    if (vsp != 0 && place_meeting(x, y + vsp, OBJ_Boss_Solid)) {
		var vertical_block = instance_place(x, y + vsp, OBJ_Boss_Solid);
		if (vertical_block.object_index == OBJ_Boss_oneway) {
	        if (vsp > 0 && !dropping_through) {
				if y< vertical_block.y {
		            while (!place_meeting(x, y + 1, OBJ_Boss_oneway) && place_meeting(x, y + sign(vsp), OBJ_Boss_Solid)) {
		                y += sign(vsp);
		            }
					vsp = 0;
				}
			}
	    } 
		else {
	        while (!place_meeting(x, y + sign(vsp), OBJ_Boss_Solid)) y += sign(vsp);
	        vsp = 0;
			}
	    }
    y += vsp;
	if (!place_meeting(x, y, OBJ_Boss_oneway)) {
	    dropping_through = false;
	}