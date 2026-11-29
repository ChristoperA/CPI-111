var w = round(sprite_get_width(SPR_solid) * image_xscale);
var h = round(sprite_get_height(SPR_solid) * image_yscale);
for (var ty = 0; ty < h; ty += 64) {
    var ph = min(64, h - ty);
    for (var tx = 0; tx < w; tx += 64) {
        var pw = min(64, w - tx);
        var tile;
        var pattern = floor((x + tx) / 64) + floor(ty / 64);
        if (ty == 0) {
            tile = (pattern mod 4 == 0) ? SPR_dirt_top_b : SPR_dirt_top_a;
        } else {
            tile = (pattern mod 3 == 0) ? SPR_dirt_fill_b : SPR_dirt_fill_a;
        }
        draw_sprite_part(tile, 0, 0, 0, pw, ph, x + tx, y + ty);
    }
}
