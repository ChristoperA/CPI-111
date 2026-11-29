draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);
draw_text(22, 13, "HEALTH");

draw_sprite_ext(SPR_Healthbase, 0, 23, 40, 0.60, 0.48, 0, c_white, 1);
var hp_art = SPR_health0;
if (hp >= 3) hp_art = SPR_healthfull;
else if (hp == 2) hp_art = SPR_health2;
else if (hp == 1) hp_art = SPR_health1;
draw_sprite_ext(hp_art, 0, 142, 58, 0.70, 0.70, 0, c_white, 1);

if (lasso) {
    draw_sprite_ext(SPR_lasso_display, 0, 292, 73, 0.90, 0.90, 0, c_white, 1);
}

draw_set_alpha(0.85);
draw_text(22, 148, "A/D: WALK  |  SPACE: JUMP  |  CLICK ROCK: LASSO  |  CLICK ELSEWHERE: SHOOT");
draw_set_alpha(1);
