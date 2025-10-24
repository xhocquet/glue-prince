//// Reset some state
// Reset hover tile
if (hover_tile != noone) {
	hover_tile.is_hover = 0;
	hover_tile = noone;
}

// Deck hover
for (var i = 0; i < hand_size; i++) {
	var hand_x = rect_x + 60 + ((1 + i) * tile_size);
	if (
		point_in_rectangle(
			mouse_x,
			mouse_y,
			hand_x,
			rect_y,
			hand_x + tile_size,
			rect_y + tile_size
		)
	) {
		hover_tile = hand_tiles[i];
		hover_tile.is_hover = 1;
	}
}

//// Input Handlers
// Keyboard handler
if (keyboard_check_pressed(vk_anykey)) {
	if (keyboard_check_pressed(ord("E"))) {
		if (selected_hand_tile == noone || is_undefined(selected_hand_tile)) {
			return;
		}
		if (
			objRoomMain.selected_tile == noone
			|| is_undefined(objRoomMain.selected_tile)
		) {
			return;
		}

		var doors = selected_hand_tile.door_statuses;
		show_debug_message("doors setting" + string(doors));

		// Set and update placed tile
		var room_tile = objRoomMain.selected_tile;
		room_tile.door_statuses = doors;
		room_tile.is_placed = 1;
		room_tile.is_selected = 0;
		room_tile.is_placeable = 0;

		// Refresh hand
		selected_hand_tile.is_selected = 0;
		selected_hand_tile = noone;
		hand[selected_hand_index] = noone;
		draw_card_to_hand(selected_hand_index);
		selected_hand_index = -1;
		objRoomMain.selected_tile = noone;

		refresh_grid(objRoomMain);
	}
}

// Mouse handlers
if (mouse_check_button_pressed(mb_left)) {
	if (hover_tile == noone || is_undefined(hover_tile)) {
		return;
	}
	if (hover_tile.is_hand_tile) {
		if (selected_hand_tile != noone) {
			selected_hand_tile.is_selected = 0;
			selected_hand_tile = noone;
		}
		selected_hand_index = array_get_index(hand_tiles, hover_tile);
		selected_hand_tile = hover_tile;
		selected_hand_tile.is_selected = 1;
	}
}
