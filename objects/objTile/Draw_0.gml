// Surfaces
if (!surface_exists(surface_id)) {
	surface_id = surface_create(tile_size, tile_size);
}

if (is_hover == 1) {
	image_blend = c_yellow;
} else {
	image_blend = c_white;
}

if (is_placed) {
	sprite_index = sprCrossroads;
}
if (is_placeable) {
	sprite_index = sprForest;
}
if (is_deck_tile) {
	sprite_index = sprTileFaceDown;
}
if (is_hand_tile) {
	sprite_index = sprCrossroads;
}

draw_sprite_ext(sprite_index, 0, x, y, 0.75, 0.75, 0, image_blend, 1);

if (is_selected) {
	draw_sprite_ext(sprForestSelectedTooltip, 0, x, y, 0.75, 0.75, 0, image_blend, 1);
}

if (is_end_tile) {
	draw_sprite_ext(sprChest, 0, x + half_tile, y + half_tile, 0.3, 0.3, 0, c_white, 1);
}

if (has_enemy) {
    var idle_frame = floor(current_time div 300) mod 4; // gives 0–3
    draw_sprite_ext(enemy_sprite_index, idle_frame, x + half_tile, y + half_tile, 2, 2, 0, c_white, 1);
}

if (rolling_dice) {
    draw_sprite_ext(sprDiceRoll, rolling_dice_frame, x + quarter_tile, y + quarter_tile, 0.15, 0.15, 0, c_white, 1);
}

// Draw door status circle
var s = tile_size * 0.05;
var unknown_color = c_gray;
var possible_color = c_green;
var impossible_color = c_red;
var verticalDotOffset = y + half_tile - 3;
var horizontalDotOffset = x + half_tile - 1;
var door_margin = 0.2;

for (var d = 0; d < global.NUM_DIRECTIONS; d++) {
	if (is_deck_tile) {
		continue;
	}

	var status = door_statuses[d];
	if (status == DoorStatus.Unknown) {
		draw_set_color(unknown_color);
	} else if (status == DoorStatus.Possible) {
		draw_set_color(possible_color);
	} else {
		draw_set_color(impossible_color);
	}

	switch (d) {
		case Direction.Up:
			draw_circle(horizontalDotOffset, y + door_margin + s * 2, s, false);
			draw_set_color(c_black);
			draw_circle(horizontalDotOffset, y + door_margin + s * 2, s, true);
			break;
		case Direction.Right:
			draw_circle(x + tile_size - door_margin - s * 2, verticalDotOffset, s, false);
			draw_set_color(c_black);
			draw_circle(x + tile_size - door_margin - s * 2, verticalDotOffset, s, true);
			break;
		case Direction.Down:
			draw_circle(
				horizontalDotOffset,
				y + tile_size - door_margin - s * 2,
				s,
				false
			);
			draw_set_color(c_black);
			draw_circle(
				horizontalDotOffset,
				y + tile_size - door_margin - s * 2,
				s,
				true
			);
			break;
		case Direction.Left:
			draw_circle(x + door_margin + s * 2, verticalDotOffset, s, false);
			draw_set_color(c_black);
			draw_circle(x + door_margin + s * 2, verticalDotOffset, s, true);
			break;
	}
}

surface_set_target(surface_id);
draw_clear_alpha(c_black, 0);
draw_set_color(c_white);

var item_scale = 1.5;
var matrix = matrix_build(0, 0, 0, 0, 0, 0, item_scale, item_scale, 1);
matrix_set(matrix_world, matrix);

if (item_id != -1) {
	var tiledata = item_id | 0 | 0;
	draw_tile(tsItems, tiledata, 0, 2, 2);
}

if(!is_undefined(net_player_damage)) {
    draw_text_transformed(0,0, string(net_player_damage), 0.3, 0.3, 0);
}


// if (food_id != -1) {
// 	var tiledata = food_id | 0 | 0;
// 	draw_tile(tsFoods, tiledata, 0, 2, tile_size / item_scale - 16 - 2);
// }
// if (cheese_id != -1) {
// 	var tiledata = cheese_id | 0 | 0;
// 	draw_tile(tsCheese, tiledata, 0, tile_size / item_scale - 16 - 2, 2);
// }

matrix_set(matrix_world, matrix_build_identity());
surface_reset_target();
draw_surface(surface_id, x, y);
