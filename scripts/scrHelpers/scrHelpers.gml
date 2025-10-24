function get_next_tile(tile_grid, player_tile, dir) {
	try {
		var next_tile = noone;
		if (dir == Direction.Up && player_tile != noone) {
			next_tile = tile_grid[# player_tile.grid_x, player_tile.grid_y - 1];
			if (
				player_tile.door_statuses[Direction.Up] == DoorStatus.Impossible
				|| next_tile.door_statuses[Direction.Down] == DoorStatus.Impossible
			) {
				return noone;
			}
			return next_tile;
		}
		if (dir == Direction.Right) {
			next_tile = tile_grid[# player_tile.grid_x + 1, player_tile.grid_y];
			if (
				player_tile.door_statuses[Direction.Right] == DoorStatus.Impossible
				|| next_tile.door_statuses[Direction.Left] == DoorStatus.Impossible
			) {
				return noone;
			}
			return next_tile;
		}
		if (dir == Direction.Down) {
			next_tile = tile_grid[# player_tile.grid_x, player_tile.grid_y + 1];
			if (
				player_tile.door_statuses[Direction.Down] == DoorStatus.Impossible
				|| next_tile.door_statuses[Direction.Up] == DoorStatus.Impossible
			) {
				return noone;
			}
			return next_tile;
		}
		if (dir == Direction.Left) {
			next_tile = tile_grid[# player_tile.grid_x - 1, player_tile.grid_y];
			if (
				player_tile.door_statuses[Direction.Left] == DoorStatus.Impossible
				|| next_tile.door_statuses[Direction.Right] == DoorStatus.Impossible
			) {
				return noone;
			}
			return next_tile;
		}
	} catch (_e) {
		return noone;
	}
}

function refresh_grid(room_manager) {
	var tile_grid = room_manager.tile_grid;
	var player_tile = room_manager.player_tile;
	var start_tile = room_manager.start_tile;
	var end_tile = room_manager.end_tile;

	for (var col = 0; col < ds_grid_width(tile_grid); col++) {
		for (var row = 0; row < ds_grid_height(tile_grid); row++) {
			tile_grid[# col, row].is_placeable = 0;
		}
	}

	// On all edge tiles, set the edge door status to impossible (except start and end tiles)
	for (var col = 0; col < grid_width; col++) {
		for (var row = 0; row < grid_height; row++) {
			var tile = tile_grid[# col, row];
			if (tile != start_tile && tile != end_tile) {
				if (row == global.grid_height - 1) {
					tile.door_statuses[Direction.Down] = DoorStatus.Impossible;
				}
				if (row == 0) {
					tile.door_statuses[Direction.Up] = DoorStatus.Impossible;
				}
				if (col == global.grid_width - 1) {
					tile.door_statuses[Direction.Right] = DoorStatus.Impossible;
				}
				if (col == 0) {
					tile.door_statuses[Direction.Left] = DoorStatus.Impossible;
				}
			}
		}
	}

	if (player_tile == noone) {
		return;
	}

	var dirs = [Direction.Up, Direction.Right, Direction.Down, Direction.Left];
	for (var i = 0; i < array_length(dirs); i++) {
		var next = get_next_tile(tile_grid, player_tile, dirs[i]);
		if (next == noone || is_undefined(next)) {
			continue;
		}
		if (!next.is_placed && player_tile.door_statuses[i] != DoorStatus.Impossible) {
			next.is_placeable = 1;
		}
	}
}
