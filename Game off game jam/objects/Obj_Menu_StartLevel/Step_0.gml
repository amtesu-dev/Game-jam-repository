x = Obj_Menu.MenuXOff + XOff
y = Obj_Menu.MenuYOff + YOff

if point_in_rectangle(obj_maus.x, obj_maus.y, x, y, x + sprite_width, y + sprite_height)
{
	if mouse_check_button_pressed(mb_left)
	{
		room_goto(Room)
	}
}
