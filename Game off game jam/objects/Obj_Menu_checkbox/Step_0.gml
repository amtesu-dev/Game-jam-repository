x = Obj_Menu.MenuXOff + XOff
y = Obj_Menu.MenuYOff + YOff

if point_in_rectangle(mouse_x, mouse_y, x, y, x + sprite_width, y + sprite_height)
{
	if mouse_check_button_pressed(mb_left)
	{
		variable_global_set(variable, !variable_global_get(variable))
	}
}

if !variable_global_get(variable)
{
	sprite_index = Spr_checkbox_off
}
else
{
	sprite_index = Spr_checkbox_on
}