if (is_visible) {
	draw_self();
}
if (collision_point(mouse_x, mouse_y, id, false, true) != noone) {
    draw_set_color(c_yellow);
    draw_circle(x, y - 1, 31, true);
    draw_set_color(c_white);
}
