start = [Obj_Menu.MenuXOff + 2900, 441]
Starstart = [Obj_Menu.MenuXOff + 3200, 300]

selpos = -1

for(var i = 0; i < array_length(global.TowerUnlocks); i++)
{
	if !global.TowerUnlocks[i][1] && point_in_rectangle(obj_maus.x, obj_maus.y, start[0], i*dist + start[1], start[0] +sprite_get_width(spr_UI_panel),  i*dist + start[1] + sprite_get_height(spr_UI_panel))
	{
		selpos = i
	}
}

if mouse_check_button_pressed(mb_left) && selpos != -1
{
	if global.stars >= global.TowerUnlocks[selpos][3]
	{
		global.stars -= global.TowerUnlocks[selpos][3]
		global.TowerUnlocks[selpos][1] = true
	}
}