if (!instance_exists(OBJ_player)) exit;
if (OBJ_player.beer) sprite_index = SPR_beer_display;
else if (OBJ_player.lasso) sprite_index = SPR_lasso_display;
else sprite_index = SPR_empty;
