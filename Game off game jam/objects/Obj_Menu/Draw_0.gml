
	draw_sprite(Spr_Menu_Background, 0, MenuXOff, MenuYOff)
	
	
	
	for(var i = 0; i < array_length(global.Levels); i++)
	{
		draw_sprite(global.Levels[i][1], 0, LevelsXOff + 1920*i, MenuYOff + 1080)	
	}
	
	with Obj_menu_Btn_start draw_self()
	
draw_sprite(TitleScreen, 0, 0, TitleYOff)