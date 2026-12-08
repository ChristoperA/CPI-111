cam = view_camera[0]
var cam_x = camera_get_view_x(cam)
var cam_y = camera_get_view_y(cam)

var layers = [
    { name: "Layer_1", layer_speed: layer_1_speed },
    { name: "Layer_2", layer_speed: layer_2_speed },
    { name: "Layer_3", layer_speed: layer_3_speed },
    { name: "Layer_4", layer_speed: layer_4_speed }
]

for (var i = 0; i < array_length(layers); i++) {
    var lay_id = layer_get_id(layers[i].name)
    if (lay_id != -1) {
        layer_x(lay_id, cam_x * (1 - layers[i].layer_speed))
        layer_y(lay_id, cam_y * (1 - layers[i].layer_speed))
    }
}