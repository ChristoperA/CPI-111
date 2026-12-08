cam = view_camera[0]
cam_w = camera_get_view_width(cam)
cam_h = camera_get_view_height(cam)
cam_x = camera_get_view_x(cam)
cam_y = camera_get_view_y(cam)

if (instance_exists(OBJ_player)) {
    player_x = OBJ_player.x
    player_y = OBJ_player.y

    deadzone_w = 260
    deadzone_h = 160

    center_x = cam_x + (cam_w)/2
    center_y = cam_y + (cam_h)/2

    left_bound   = center_x - (deadzone_w)/2
    right_bound  = center_x + (deadzone_w)/2
    top_bound    = center_y - (deadzone_h)/2
    bottom_bound = center_y + (deadzone_h)/2

    if (player_x < left_bound) {
        cam_x -= (left_bound - player_x)
    } else if (player_x > right_bound) {
        cam_x += (player_x - right_bound)
    }

    if (player_y < top_bound) {
        cam_y -= (top_bound - player_y)
    } else if (player_y > bottom_bound) {
        cam_y += (player_y - bottom_bound)
    }

    smooth = 0.2
    cur_x = lerp(camera_get_view_x(cam), cam_x, smooth)
    cur_y = lerp(camera_get_view_y(cam), cam_y, smooth)

    cur_x = clamp(cur_x, 0, max(0, room_width - cam_w))
    cur_y = clamp(cur_y, 0, max(0, room_height - cam_h))

    camera_set_view_pos(cam, cur_x, cur_y)
}