/// @description Destroy if the shell is at the left

if (other.x < bbox_left)
	with (other) event_user(15);