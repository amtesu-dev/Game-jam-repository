
	draw_sprite(Spr_Menu_Background, 0, MenuXOff, MenuYOff)

	
draw_sprite(TitleScreen, 0, 0, TitleYOff)

draw_sprite(spr_menu_DTS, 0, BASE_W/2, MenuYOff + 2*1080)

draw_set_colour(c_black)
draw_set_alpha(LvlLoad/MaxLvlLoad)
draw_rectangle(0, 0, BASE_W, BASE_H, false)
draw_set_alpha(1) 
draw_set_colour(c_white)