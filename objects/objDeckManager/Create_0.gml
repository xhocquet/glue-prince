// Imports from other managers
grid_width = global.grid_width;
grid_height = global.grid_height;
tile_size = global.tile_size;
grid_total_width = global.grid_total_width;
grid_total_height = global.grid_total_height;

// Display settings
margin = 100;
padding = 8;
rect_x = padding;
rect_y = grid_total_height + margin;

// Selected tile
selected_hand_index = -1;
selected_hand_tile = noone;
hover_tile = noone;

card_distributions = [
	{
		count: 5,
		doors: [
			DoorStatus.Possible,
			DoorStatus.Impossible,
			DoorStatus.Possible,
			DoorStatus.Possible
		],
	},
	{
		count: 5,
		doors: [
			DoorStatus.Possible,
			DoorStatus.Possible,
			DoorStatus.Possible,
			DoorStatus.Impossible
		],
	},
	{
		count: 5,
		doors: [
			DoorStatus.Possible,
			DoorStatus.Impossible,
			DoorStatus.Possible,
			DoorStatus.Impossible
		],
	},
	{count: 2, doors: array_create(global.NUM_DIRECTIONS, DoorStatus.Possible)}
];

// Deck settings
// deck_size = array_reduce(card_distributions, function(a, b, i) { return a + b.count; }, 0);
hand_size = 3;
hand = array_create(hand_size);
hand_tiles = array_create(hand_size, noone);
deck = [];

deck_tile = instance_create_layer(rect_x, rect_y, global.LAYER_INSTANCES, objTile);
deck_tile.is_deck_tile = 1;

// Create deck
for (var i = 0; i < array_length(card_distributions); i++) {
	var dist = card_distributions[i];
	for (var j = 0; j < dist.count; j++) {
		array_push(deck, dist.doors);
	}
}
// Shuffle deck
deck_length = array_length(deck);
for (var i = deck_length - 1; i > 0; i--) {
	var j = irandom(i);
	var temp = deck[i];
	deck[i] = deck[j];
	deck[j] = temp;
}

// Create hand
draw_card_to_hand(0);
draw_card_to_hand(1);
draw_card_to_hand(2);

// Method to draw a card into the hand
function draw_card_to_hand(hand_index) {
	var card = array_pop(deck);
	hand[hand_index] = card;
	if (hand_tiles[hand_index] == noone) {
		hand_tiles[hand_index] = instance_create_layer(
			rect_x + 60 + ((1 + hand_index) * tile_size),
			rect_y,
			global.LAYER_INSTANCES,
			objTile
		);
		hand_tiles[hand_index].is_hand_tile = 1;
	}
	hand_tiles[hand_index].door_statuses = card;
}
