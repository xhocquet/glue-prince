//// Terminal State Checks
// Win state
if (!is_game_over && player_tile == end_tile) {
	is_game_over = 1;
	global.end_score = player_stamina * 100;
	room_goto(roomEnd);
}

// Lose State
if (player_stamina <= 0) {
	is_game_over = 1;
	global.end_message = "Ran out of stamina.";
	room_goto(roomEnd);
}

// Reset hover tile
if (hover_tile != noone) {
	hover_tile.is_hover = 0;
	hover_tile = noone;
}

// Reset sequence
if (sequence_id != 0) {
	if (layer_sequence_is_finished(sequence_id)) {
		layer_sequence_destroy(sequence_id);
		sequence_id = 0;
	}
}

var mouse_x_grid = floor(mouse_x / tile_size);
var mouse_y_grid = floor(mouse_y / tile_size);
var valid_mouse_grid =
	(mouse_x_grid >= 0)
	&& (mouse_x_grid < grid_width)
	&& (mouse_y_grid >= 0)
	&& (mouse_y_grid < grid_height);

if (valid_mouse_grid) {
	hover_tile = tile_grid[# mouse_x_grid, mouse_y_grid];
	hover_tile.is_hover = 1;
}

//// Input Handlers
// Keyboard handler
if (keyboard_check_pressed(vk_anykey)) {
	var next_tile = noone;
	var sequence_klass = seqPlayerMoveUp;

	// Starts outside the board
	if (keyboard_check_pressed(ord("W")) && (player_tile == noone)) {
		next_tile = start_tile;
	} else {
		if (keyboard_check_pressed(ord("W"))) {
			next_tile = get_next_tile(tile_grid, player_tile, Direction.Up);
		} else if (keyboard_check_pressed(ord("D"))) {
			next_tile = get_next_tile(tile_grid, player_tile, Direction.Right);
			sequence_klass = seqPlayerMoveRight;
		} else if (keyboard_check_pressed(ord("S"))) {
			next_tile = get_next_tile(tile_grid, player_tile, Direction.Down);
			sequence_klass = seqPlayerMoveDown;
		} else if (keyboard_check_pressed(ord("A"))) {
			next_tile = get_next_tile(tile_grid, player_tile, Direction.Left);
			sequence_klass = seqPlayerMoveLeft;
		}
	}

	if (next_tile == noone || is_undefined(next_tile)) {
		return;
	}
    
	if (!next_tile.is_placed) {
		return;
	}
    
    if (next_tile.has_enemy) {
        var enemy_strength = 8;
        
        next_tile.net_player_damage = random_range(0, player_strength) - random_range(0, enemy_strength);
        if(next_tile.net_player_damage > -1) {
            next_tile.has_enemy = 0;
            next_tile.enemy_id = -1;
        }
        next_tile.rolling_dice = 1;
        next_tile.rolling_dice_frame = 0;
    }

	try {
		player_tile.has_player = 0;
	} catch (_e) {} // Handle start tile
	next_tile.has_player = 1;

	if (next_tile.item_id != -1) {
		player_stamina += 2;
		next_tile.item_id = -1;
	}

	if (player_tile == noone) {
		sequence_id = layer_sequence_create(
			global.LAYER_INSTANCES,
			player_spawn_x,
			player_spawn_y,
			seqPlayerMoveSpawn
		);
	} else {
		sequence_id = layer_sequence_create(
			global.LAYER_INSTANCES,
			player_tile.x + half_tile,
			player_tile.y + half_tile,
			sequence_klass
		);
	}
	player_tile = next_tile;
	player_stamina--;

	refresh_grid(self);
}

// Mouse handler
if (mouse_check_button_pressed(mb_left)) {
	if (hover_tile == noone || is_undefined(hover_tile)) {
		return;
	}
	if (hover_tile.is_placeable) {
		if (selected_tile != noone) {
			selected_tile.is_selected = 0;
			selected_tile = noone;
		}

		selected_tile = hover_tile;
		selected_tile.is_selected = 1;
	}
}
