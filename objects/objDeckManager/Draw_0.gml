var rect_x2 = rect_x + grid_total_width - padding - padding;
var rect_y2 = window_get_height() - padding;

// draw_set_font(Font1);
draw_set_color(c_white);
draw_text_transformed(
	rect_x,
	grid_total_height + (padding * 10),
	"Deck " + string(array_length(deck)),
	0.3,
	0.3,
	0
);

if (selected_hand_index == -1) {
	draw_text_transformed(
		rect_x + 120,
		grid_total_height + (padding * 10),
		"click - select tile",
		0.3,
		0.3,
		0
	);
} else {
	draw_text_transformed(
		rect_x + 120,
		grid_total_height + (padding * 10),
		"'e' - place",
		0.3,
		0.3,
		0
	);
}
