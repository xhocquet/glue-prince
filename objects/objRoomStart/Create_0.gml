abaddon_font = font_add("Abaddon Bold.ttf", 72, false, false, 32, 128);
draw_set_font(abaddon_font);

menu_items = ["Play", "Settings", "Exit"];
selected_menu_item = 0;

function selectMenuItem(i) {
	if (i == 0) {
		room_goto(roomMain);
	} else if (i == 1) {} else if (i == 2) {
		game_end();
	}
}
