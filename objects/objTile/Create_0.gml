// Globals
tile_size = global.tile_size;
quarter_tile = global.quarter_tile;
half_tile = global.half_tile;

// Tile properties
grid_x = 0;
grid_y = 0;

surface_id = -1; // -1 = no surface, 0+ = index of surface
sequence_id = -1; // -1 = no sequence

// tile_type = 0; // 0 = empty, 1 = occupied
is_hover = 0; // 0 = empty, 1 = hovered
is_start_tile = 0; // 0 = false, 1 = true
is_end_tile = 0; // 0 = false, 1 = true
is_placeable = 0; // 0 = false, 1 = true
is_placed = 0; // 0 = false, 1 = true
is_deck_tile = 0; // 0 = false, 1 = true
is_hand_tile = 0; // 0 = false, 1 = true
is_selected = 0; // 0 = false, 1 = true
has_player = 0; // 0 = false, 1 = true
has_enemy = 0; // 0 = false, 1 = true

item_id = -1; // -1 = no item, 0+ = index of sprite
cheese_id = -1;
food_id = -1;
enemy_id = -1;

net_player_damage = undefined; // undefined = fight not processed, # = damage lost/leftover

// Door statuses
door_statuses = array_create(global.NUM_DIRECTIONS, DoorStatus.Unknown);

// Visual properties
image_blend = c_white;
sprite_index = sprForest;

enemy_image_index = 0;
enemy_sprite_index = -1;

rolling_dice = 0;
rolling_dice_frame = -1;