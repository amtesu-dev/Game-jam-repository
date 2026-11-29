var dist = 130
var start = [Obj_Menu.MenuXOff + 2900, 441]

for(var i = 0; i < array_length(global.TowerUnlocks); i++)
{
	draw_sprite(spr_UI_panel, 0, start[0], i*dist + start[1])
	draw_sprite(global.TowerUnlocks[i][2], 0, start[0], i*dist + start[1])
	if !global.TowerUnlocks[i][1]
	{
		draw_sprite_ext(spr_UI_panel, 0, start[0], i*dist + start[1], 1, 1, 0, c_black, 0.3)
		draw_sprite(spr_shop_locked, 0, start[0], i*dist + start[1])
	}
}