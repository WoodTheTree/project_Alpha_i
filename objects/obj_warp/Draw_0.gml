
// ดึงค่ากล้อง (view)
var view_x = camera_get_view_x(view_camera[0]);
var view_y = camera_get_view_y(view_camera[0]);
var view_w = camera_get_view_width(view_camera[0]);
var view_h = camera_get_view_height(view_camera[0]);

// หาจุดกลางของกล้อง
var center_x = view_x + view_w / 2;
var center_y = view_y + view_h / 2;

// วาด sprite ตรงกลางจอจริงๆ
draw_sprite(sprite_index, image_index, center_x, center_y);

