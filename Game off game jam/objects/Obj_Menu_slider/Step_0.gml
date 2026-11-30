minValX = Obj_Menu.MenuXOff + minValXOff
maxValX = Obj_Menu.MenuXOff + maxValXOff

if drag = false
{
	if mouse_check_button(mb_left) && point_in_rectangle(obj_maus.x, obj_maus.y, x, y, x + sprite_width, y + sprite_height)
	{
		drag = true
	}
	
	x = (variable_global_get(variable)/(maxVal - minVal)) * (maxValXOff - minValXOff) + minValX
}
else
{
	x = clamp(obj_maus.x, minValX, maxValX)
	if !mouse_check_button(mb_left)
	{
		drag = false
	}
	
	var val = ((x - minValX)/(maxValX - minValX)) * (abs(maxVal) + abs(minVal)) + minVal
	variable_global_set(variable, val)
}