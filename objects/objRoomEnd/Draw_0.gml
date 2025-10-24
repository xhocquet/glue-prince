draw_set_color(c_white);
draw_set_halign(fa_center);
draw_text_transformed(
	room_width / 2,
	room_height - 100,
	"Press enter to play again.",
	0.5,
	0.5,
	0
);
draw_text_transformed(
	room_width / 2,
	room_height - 50,
	"Score: " + string(global.end_score),
	0.5,
	0.5,
	0
);
draw_set_halign(fa_left);
