// Draw grid overlay
draw_set_color(c_white);

// Vertical lines
for (var col = 0; col <= grid_width; col++) {
	draw_line(col * tile_size, 0, col * tile_size, grid_total_height);
}

// Horizontal lines
for (var row = 0; row <= grid_height; row++) {
	draw_line(0, row * tile_size, grid_total_width, row * tile_size);
}

draw_set_color(c_white);
draw_text_transformed(
	2,
	grid_total_height,
	"Stamina: " + string(player_stamina),
	0.3,
	0.3,
	0
);
draw_text_transformed(
	2,
	grid_total_height + 30,
	"Strength: " + string(player_strength),
	0.3,
	0.3,
	0
);

if (player_tile == noone) {
	draw_text_transformed(
		grid_total_width - 100,
		grid_total_height,
		"wasd - move",
		0.3,
		0.3,
		0
	);
} else {
	draw_text_transformed(
		grid_total_width - 140,
		grid_total_height,
		"click - select\nneighbor to explore",
		0.3,
		0.3,
		0
	);
}

if (sequence_id == 0) {
	if (player_tile == noone) {
		draw_sprite_ext(
			sprPlayer,
			0,
			player_spawn_x,
			player_spawn_y,
			0.2,
			0.2,
			0,
			c_white,
			1
		);
	} else {
		draw_sprite_ext(
			sprPlayer,
			0,
			player_tile.x + half_tile,
			player_tile.y + half_tile,
			0.2,
			0.2,
			0,
			c_white,
			1
		);
	}
} else {}
