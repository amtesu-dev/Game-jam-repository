if page != "title"
{
	if !instance_exists(Obj_Menu_sett)
	{
		instance_create_depth(x, y, depth - 1, Obj_Menu_sett)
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
	if obj_maus.x >= GoMargin && obj_maus.x <= BASE_W - GoMargin
	{
		canSwapMain = true
	}
	if canSwapMain
	{
		if MenuTgXOff = 0
		{
			if obj_maus.x > BASE_W - GoMargin
			{
				MenuTgXOff = -1920
			}
			else if obj_maus.x < GoMargin
			{
				MenuTgXOff = 1920
			}
			else if obj_maus.y > BASE_H - GoMargin
			{
				LvlLoad ++
				if LvlLoad >= MaxLvlLoad
				{
					room_goto(global.Levels[SelLvl][0])
				}
			}
			else LvlLoad = 0

			
		}
		else if MenuTgXOff = -1920
		{
			if obj_maus.x < GoMargin
			{
				MenuTgXOff = 0
				canSwapMain = false
			}
			if obj_maus.x > BASE_W - GoMargin && obj_maus.y > BASE_H - GoMargin
			{
				if !instance_exists(Obj_Menu_ye)
				{
					instance_create_depth(0, 0, depth - 999, Obj_Menu_ye)
				}
			}
		}
		else if MenuTgXOff = 1920
		{
			if obj_maus.x > BASE_W - GoMargin
			{
				MenuTgXOff = 0
				canSwapMain = false
			}
		}
		
	}
	
	
}

if !canSwapMain
{
	LvlLoad = 0
}





MenuXOff = lerp(MenuXOff, MenuTgXOff, 0.2)
MenuYOff = lerp(MenuYOff, MenuTgYOff, 0.2)

LevelsXOff = lerp(LevelsXOff, LevelsTgXOff, 0.2)