draw_self();

var left = 294;
var top = room_height/6;

var w = 1097-left;
draw_set_color(c_black);
draw_rectangle(left, top,left+ w, top + 9, false);
draw_set_color(c_red);
draw_rectangle(left + 2, top + 2,left + (w *hp / max_hp) , top + 7, false);
draw_set_color(c_white);



