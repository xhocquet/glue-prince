randomise();
lay_id = layer_get_id("Tiles");
map_id = layer_tilemap_get_id(lay_id);
sequence_id = 0;
global._tilemap = map_id;

abaddon_font = font_add("Abaddon Bold.ttf", 72, false, false, 32, 128);
draw_set_font(abaddon_font);

// Grid settings
grid_width = global.grid_width;
grid_height = global.grid_height;
tile_size = global.tile_size;
half_tile = global.half_tile;
quarter_tile = global.quarter_tile;
grid_total_width = global.grid_total_width;
grid_total_height = global.grid_total_height;

tile_grid = ds_grid_create(grid_width, grid_height);

// Specific tiles
hover_tile = noone;
start_tile = noone;
end_tile = noone;
player_tile = noone;
selected_tile = noone;

// Player initial state
global.end_score = 0;
global.end_message = "";

player_stamina = 10;
player_strength = 10;
is_game_over = 0;

// Initialize grid with empty tiles and surfaces grid
for (var col = 0; col < grid_width; col++) {
	for (var row = 0; row < grid_height; row++) {
		var tile = instance_create_layer(
			(col * tile_size),
			(row * tile_size),
			global.LAYER_INSTANCES,
			objTile
		);
		tile.grid_x = col;
		tile.grid_y = row;

		// 10% chance to spawn an item
		tile.item_id = random(1) < 0.1 ? irandom_range(1, 10) : -1;
        
        // 5% chance to spawn enemy
        if (random(1) < 0.2) {
            tile.has_enemy = 1;
            tile.enemy_id = 1;
            
        }

		// 20% chance to spawn a food
		// tile.food_id = random(1) < 0.2 ? irandom_range(1, 20) : -1;

		// 30% chance to spawn a cheese
		// tile.cheese_id = random(1) < 0.3 ? irandom_range(1, 30) : -1;

		tile_grid[# col, row] = tile;
	}
}

// Setup starting tile and first choice
start_tile = tile_grid[# 2, grid_height - 1];
start_tile.is_start_tile = 1;
start_tile.is_placed = 1;
start_tile.door_statuses = array_create(global.NUM_DIRECTIONS, DoorStatus.Possible);

player_spawn_x = start_tile.x + half_tile;
player_spawn_y = grid_total_height + quarter_tile;

// Set up end target tile
end_tile = tile_grid[# 2, 0];
end_tile.is_end_tile = 1;
end_tile.door_statuses = array_create(global.NUM_DIRECTIONS, DoorStatus.Possible);

refresh_grid(self);
