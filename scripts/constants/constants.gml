// Layout settings
global.header_height = 120;
global.grid_width = 10;
global.grid_height = 5;
global.tile_size = 96;
global.half_tile = global.tile_size / 2;
global.quarter_tile = global.tile_size / 4;
global.grid_total_width = global.grid_width * global.tile_size;
global.grid_total_height = global.grid_height * global.tile_size;

// Enums
enum Direction {
	Up = 0,
	Right = 1,
	Down = 2,
	Left = 3,
}

enum DoorStatus {
	Unknown = 0,
	Possible = 1,
	Impossible = 2,
}

// General counts
global.NUM_DIRECTIONS = 4;

// Layers
global.LAYER_INSTANCES = "Instances";
