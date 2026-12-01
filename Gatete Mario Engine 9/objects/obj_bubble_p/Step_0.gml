/// @description Bubble logic

//If the item is frozen
if (freeze == false) {

	x += xspeed;
	y += yspeed;
}

#region SCALE / MOTION

	//Increase scale
	scale += 0.05;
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
	xspeed = max(0.0324, abs(xspeed)-0.0324)*sign(xspeed);
	if ((xspeed < 0.05) && (xspeed > -0.05))
		xspeed = 0;
	
	//Start floating up when horizontal speed is 0
	if (xspeed == 0) {
	
		//If the bubble is not floating
		if (floatready == 0) {
		
			yspeed = -0.25;
			ynew = y;
			floatready = 1;
		}
		
		//Otherwise, bob up and down
		else
			yspeed += (y < ynew) ? 0.01 : -0.01;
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