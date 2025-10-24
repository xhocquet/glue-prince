draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_color(c_maroon);
draw_text(room_width / 2, 155, "Glue Prince");
for (var i = 0; i < array_length(menu_items); i++) {
	if (i == selected_menu_item) {
		draw_set_color(c_white);
	} else {
		draw_set_color(c_maroon);
	}
	draw_text_transformed(room_width / 2, 370 + (i * 100), menu_items[i], 0.45, 0.45, 0);
}
draw_set_halign(fa_left);
