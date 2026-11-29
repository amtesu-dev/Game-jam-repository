if place_meeting(x, y, obj_dudes_parent)
{
	instance_destroy()
	instance_create_depth(x, y, depth, obj_bullet_mortar_explosion,{dmg: dmg})
}