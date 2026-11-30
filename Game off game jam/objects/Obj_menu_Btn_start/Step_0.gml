if point_in_rectangle(obj_maus.x, obj_maus.y, bbox_left, bbox_top, bbox_right, bbox_bottom)
{
	TgYOff = -100
	if mouse_check_button_pressed(mb_left)
	{
		Obj_Menu.page = "LvSelect"
		Obj_Menu.canSwapMain = false
	}
}
else TgYOff = 0
YOff = lerp(YOff, TgYOff, 0.2)
x = Obj_Menu.MenuXOff + 310
y = 570 + Obj_Menu.MenuYOff + YOff