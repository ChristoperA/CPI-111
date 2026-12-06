draw_self();
var w = 64;
var left = x - w / 2;
var top = y - 47;
draw_set_color(c_black);
draw_rectangle(left, top, left + w, top + 9, false);
draw_set_color(c_red);
draw_rectangle(left + 2, top + 2, left + 2 + (w - 4) * hp / max_hp, top + 7, false);
draw_set_color(c_white);
