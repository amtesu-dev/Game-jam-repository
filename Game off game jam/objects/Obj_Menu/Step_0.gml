if page != "title"
{
	if !instance_exists(Obj_menu_Btn_lvl_sel_nextLvl)
	{
		instance_create_depth(x, y, depth - 1, Obj_menu_Btn_lvl_sel_nextLvl)
	}
	if !instance_exists(Obj_Menu_sett)
	{
		instance_create_depth(x, y, depth - 1, Obj_Menu_sett)
	}
	if !instance_exists(Obj_menu_Btn_back)
	{
		instance_create_depth(x, y, depth - 1, Obj_menu_Btn_back)
	}
	if !instance_exists(Obj_menu_Btn_start)
	{
		instance_create_depth(x, y, depth - 1, Obj_menu_Btn_start)
	}
	if !instance_exists(Obj_Menu_Shop)
	{
		instance_create_depth(x, y, depth - 1, Obj_Menu_Shop)
}
}

if page = "title"
{
	if keyboard_check_pressed(vk_anykey)
	{
		page = "title_down"
	}

	TitleYOff = 0
}
else if page = "title_down"
{
	TitleYOff = lerp(TitleYOff, MaxDownTitleYOff, 0.2)
	if round(TitleYOff/10)*10 = round(MaxDownTitleYOff/10)*10
	{
		page = "title_up"
	}
}
else if page = "title_up"
{
	TitleYOff -= 250
	if TitleYOff < -1800
	{
		page = "main"
	}
}

if page = "main"
{
	MenuTgYOff = 0
	#region btn
	
	#endregion
	if canSwapMain
	{
		if MenuTgXOff = 0
		{
			if mouse_x > BASE_W - GoMargin
			{
				MenuTgXOff = -1920
			}
			else if mouse_x < GoMargin
			{
				MenuTgXOff = 1920
			}
		}
		else if MenuTgXOff = -1920
		{
			if mouse_x < GoMargin
			{
				MenuTgXOff = 0
				canSwapMain = false
			}
		}
		else if MenuTgXOff = 1920
		{
			if mouse_x > BASE_W - GoMargin
			{
				MenuTgXOff = 0
				canSwapMain = false
			}
		}
	}
	if mouse_x >= GoMargin && mouse_x <= BASE_W - GoMargin
	{
		canSwapMain = true
	}
	
	
}
else
{
}

if page = "LvSelect"
{
	MenuTgYOff = -1080
	
	if SelLvl > SelLvlMax
	{
		SelLvl = 0
	}
}






MenuXOff = lerp(MenuXOff, MenuTgXOff, 0.2)
MenuYOff = lerp(MenuYOff, MenuTgYOff, 0.2)