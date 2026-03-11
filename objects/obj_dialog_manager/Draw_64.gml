
var w = display_get_gui_width();
var h = display_get_gui_height();

box_x1 = (w - 540) / 2
box_y1 = (h - 120 - 20)

box_x2 = box_x1 + 540
box_y2 = box_y1 + 120

if (dialog_open) {
	draw_set_color(c_white);
    draw_rectangle(box_x1, box_y1, box_x2, box_y2, false);
	
	draw_set_color(c_black);

    draw_text(box_x1 + 20, box_y1 + 20,dialog_text[text_index]);
}