// Inherit the parent event
event_inherited();

if (attack_animation_active) {
	sprite_index = attack_sprite;
	exit;
}

image_angle = 0;

if (direction <= 45 or direction >= 315)
{
	moving_dir = MOVE_DIR.RIGHT;
}
else if (direction >= 225 or direction <= 315)
{
	moving_dir = MOVE_DIR.DOWN;
}
else if (direction >= 135 or direction <= 225)
{
	moving_dir = MOVE_DIR.LEFT;
}
else if (direction >= 45 or direction <= 135)
{
	moving_dir = MOVE_DIR.UP;
}


switch (moving_dir)
{
	case MOVE_DIR.RIGHT:
		sprite_index = struct_sprites.right
		image_xscale = -1
	break;
	
	case MOVE_DIR.LEFT:
		sprite_index = struct_sprites.left
		image_xscale = 1
	break;
	
	case MOVE_DIR.UP:
		sprite_index = struct_sprites.up
		image_xscale = 1
	break;
	
	case MOVE_DIR.DOWN:
		sprite_index = struct_sprites.down
		image_xscale = 1
	break;
	
}

