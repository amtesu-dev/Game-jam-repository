

for(var i = 0; i < array_length(global.TowerUnlocks); i++)
{
	draw_sprite(spr_UI_panel, 0, start[0], i*dist + start[1])
	draw_sprite(global.TowerUnlocks[i][2], 0, start[0], i*dist + start[1])
	if !global.TowerUnlocks[i][1]
	{
		draw_sprite_ext(spr_UI_panel, 0, start[0], i*dist + start[1], 1, 1, 0, c_black, 0.3)
		draw_sprite(spr_shop_locked, 0, start[0], i*dist + start[1])
		var size = 5
		draw_set_font(fnt_ui)
		draw_text_ext_transformed(start[0] + sprite_get_width(spr_UI_panel), i*dist + start[1] - 6*size, global.TowerUnlocks[i][4] + ":" + string(global.TowerUnlocks[i][3]), 0, 200, size, size, 0)
		draw_set_font(fnt_def)	
	}
	if selpos = i
	{
		draw_sprite_ext(spr_UI_panel, 0, start[0], i*dist + start[1], 1, 1, 0, c_black, 0.3)
	}
}


draw_sprite(spr_UI_star, 0, Starstart[0], Starstart[1])
draw_set_font(fnt_ui)
draw_text_ext_transformed(Starstart[0] + sprite_get_width(spr_UI_star), Starstart[1], global.stars, 0, 200, 5, 5, 0)
draw_set_font(fnt_def)