if (lasso_active && instance_exists(lasso_target)) {
    var rope_start_x = x;
    var rope_start_y = y - 29;
    var rope_end_x = lasso_target.x;
    var rope_end_y = lasso_target.y;
    var length = point_distance(rope_start_x, rope_start_y, rope_end_x, rope_end_y);
    var angle = point_direction(rope_start_x, rope_start_y, rope_end_x, rope_end_y);
    var tile_size = sprite_get_width(SPR_lasso_rope);
    var count = ceil(length / tile_size);
    for (var s = 0; s < count; s++) {
        var start_offset = s * tile_size;
        var segment_length = min(tile_size, length - start_offset);
        var sx = rope_start_x + lengthdir_x(start_offset, angle);
        var sy = rope_start_y + lengthdir_y(start_offset, angle);
        draw_sprite_ext(SPR_lasso_rope, 0, sx, sy, segment_length / tile_size, 1, angle, c_white, 1);
    }
}

draw_self();
draw_circle(x, y, lasso_range, true)
if (hurt_timer > 0 && (floor(hurt_timer * 12) mod 2 == 0)) {
    draw_set_alpha(0.22);
    draw_set_color(c_white);
    draw_circle(x, y - 25, 30, false);
    draw_set_alpha(1);
}

if (grade_popup_timer > 0 && grade_popup > 0) {
    var popup_sprite = (grade_popup == 2) ? SPR_grade_perfect : SPR_grade_good;
    var elapsed = grade_popup_duration - grade_popup_timer;
    var popup_y = y - 85 - elapsed * 20;
    var popup_alpha = min(1, grade_popup_timer * 5);
    draw_sprite_ext(popup_sprite, 0, x, popup_y, 0.75, 0.75, 0, c_white, popup_alpha);
}
