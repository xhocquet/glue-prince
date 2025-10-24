// Mouse hover
for (var i = 0; i < array_length(menu_items); i++) {
	if (
		point_in_rectangle(
			mouse_x,
			mouse_y,
			room_width / 2 - 100,
			370 + (i * 100),
			room_width / 2 + 100,
			370 + (i * 100) + 50
		)
	) {
		selected_menu_item = i;
		// Mouse click
		if (mouse_check_button_pressed(mb_left)) {
			selectMenuItem(selected_menu_item);
		}
	}
}

// Menu nav
if (keyboard_check_pressed(vk_enter)) {} else if (
	keyboard_check_pressed(ord("W")) || keyboard_check_pressed(vk_up)
) {
	if (selected_menu_item == -1 || selected_menu_item == 0) {
		selected_menu_item = 2;
	} else {
		selected_menu_item--;
	}
} else if (keyboard_check_pressed(ord("S")) || keyboard_check_pressed(vk_down)) {
	if (selected_menu_item == -1 || selected_menu_item == 2) {
		selected_menu_item = 0;
	} else {
		selected_menu_item++;
	}
}
