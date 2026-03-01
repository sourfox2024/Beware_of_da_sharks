x_speed = 0;
y_speed += grav; // add gravity to y_speed

if keyboard_check(vk_right) { // if right arrow key pressed
	x_speed = movement_speed; // move right
} else if keyboard_check(vk_left) { // if left key pressed
	x_speed = -movement_speed; // move left
}

move_and_collide(x_speed, y_speed, oSolid);

if(place_meeting(x, y + 1, oSolid)) { // if sprite on ground
	if (keyboard_check_pressed(vk_up)) { // if arrow key up pre
		y_speed = -40;
	} else {
		y_speed = 0;
	}
}

if (place_meeting(x, y, ospikes)) { // if heidi collide with spikes
	game_restart()
}

if (y > room_height or y < 0 or x > room_width or x < 0) { // if place is outside of room
	game_restart();
}

if keyboard_check(vk_right) {
	x_speed = movement_speed;
	image_xscale = 1; // reset sprite so she face left
} else if keyboard_check(vk_left) {
	x_speed = -movement_speed;
	image_xscale = -1;  // flip heidi to face right
}