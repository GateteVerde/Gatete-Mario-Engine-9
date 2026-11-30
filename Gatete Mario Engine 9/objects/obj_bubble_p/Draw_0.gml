/// @description Render Bubble

//If this bubble captured a enemy, draw a coin inside
if (capture > 0) {

	if (capture == 2)
		draw_sprite_ext(spr_coin_npc, image_index, screen_round(x), screen_round(y - 4), 1, 1, 0, c_white, 1);
	else {

		//Offset
		var yoffset = (sprite_get_yoffset(enemy_spr) == 0) ? 16 : sprite_get_yoffset(enemy_spr);
		
		//Render
		if (yoffset > 0)
			draw_sprite_ext(enemy_spr, 0, round(bbox_left + bbox_right) / 2, round(bbox_top + bbox_bottom) / 2, enemy_scale, enemy_scale, enemy_angle, c_white, 1);
		else
			draw_sprite_custom_origin(enemy_spr, 0, round(bbox_left + bbox_right) / 2, round(bbox_top + bbox_bottom) - 24, sprite_get_xoffset(enemy_spr), 8, enemy_scale, enemy_scale, enemy_angle, c_white, 1);
	}
}

//Draw the bubble
draw_sprite_ext(sprite_index, image_index, screen_round(x), screen_round(y + 1), scale, scale, image_angle, image_blend, image_alpha);