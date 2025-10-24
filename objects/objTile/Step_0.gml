
if (has_enemy) {
    enemy_sprite_index = sprPig;
    //image_speed  = 0.2; // slow loop
    if (enemy_image_index < 0 || enemy_image_index > 4) {
        enemy_image_index = 0;
    }
}

// Turn off dice anim. once complete
if (rolling_dice) {
    rolling_dice_frame = floor(current_time div 300) mod 6;
    show_debug_message(string(rolling_dice_frame));
    if (rolling_dice_frame > 4) {
        rolling_dice = -1;
    }
}