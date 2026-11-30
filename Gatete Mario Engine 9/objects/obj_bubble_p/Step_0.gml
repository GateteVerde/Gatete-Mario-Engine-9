/// @description Bubble logic

//If the item is frozen
if (freeze == false) {

	x += xspeed;
	y += yspeed;
}

#region SCALE / MOTION

	//Increase scale
	scale += 0.0324;
	if (scale > 1) {
		
		//Prevent scaling up
		scale = 1;
		
		//Trigger bubble functions
		if (ready == 0) {
			
			ready = 1;
			alarm[0] = 240;
			alarm[1] = 360;
		}
	}

	//Slowdown horizontal speed
	xspeed = max(0.025, abs(xspeed)-0.025)*sign(xspeed);
	
	//Manage scale
	if (capture == 1) {
	
		enemy_angle += 10;
		enemy_scale -= 0.02;
		if (enemy_scale < 0.01) {
		
			enemy_scale = 0;
			capture = 2;
		}
	}

#endregion

#region PHYSICS

	//Slope Ceiling Collision
	while (collision_rectangle(bbox_left - xspeed, bbox_top, bbox_right + xspeed, bbox_top, obj_slopeparent_ceiling, 1, 0)) {
	
		y++;
	}

	//NPC Wall & Ceiling
	ai_npc_wall(0);
	ai_npc_ceiling(0);

	//Climb Up Slopes
	while (collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom, obj_semisolid, 0, 0))
	|| (collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, obj_slopeparent, 1, 1)) 
		y--;
#endregion

//Destroy when outside the view
if (outside_view() == true)
	instance_destroy();