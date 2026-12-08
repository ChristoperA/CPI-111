draw_self()

if (RedCircle = true)
{
	blink= !blink
	draw_set_colour(c_red)
	if(!blink) {
		draw_set_alpha(0.5) draw_circle(x,y,64,false)
		}
	else {
		draw_set_alpha(0.2)
		draw_circle(x,y,128,false)
		}
	
	
}
