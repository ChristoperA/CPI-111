if (abs(OBJ_player.x - x) < range) {
	in_range = true	
}
else {
	in_range = false	
}
show_debug_message(in_range)