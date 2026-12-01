if !instance_exists(obj_maus)
{
	instance_create_depth(0, 0, depth - 1, obj_maus)
}
if !instance_exists(obj_camera)
{
	instance_create_depth(0, 0, depth, obj_camera)
}

if keyboard_check_pressed(vk_space) uDead(100)