x = Obj_Menu.MenuXOff + XOff
y = Obj_Menu.MenuYOff + YOff

if point_in_rectangle(obj_maus.x, obj_maus.y, x, y, x + sprite_width, y + sprite_height)
{
	if mouse_check_button_pressed(mb_left)
	{
		variable_global_set(variable, !variable_global_get(variable))
	}
}

if variable_global_get(variable)
{
	sprite_index = Spr_ChBox_On
}
else
{
	sprite_index = Spr_ChBox_Off
}