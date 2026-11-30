if !global.IniSetUp
{
	ini_open(global.saveINI)
	global.stars = ini_read_real("val", "stars", 400)
	for(var i = 0; i < array_length(global.TowerUnlocks); i++)
	{
		global.TowerUnlocks[i][1] = ini_read_real("towers", global.TowerUnlocks[i][4], false)
	}
	ini_close()
	global.IniSetUp = true
}

if keyboard_check(vk_control) && keyboard_check_pressed(ord("R"))
{
	global.stars = 0
	for(var i = 0; i < array_length(global.TowerUnlocks); i++)
	{
		if global.TowerUnlocks[i][0] != obj_tower_cannon
		{
			global.TowerUnlocks[i][1] = false
		}
		else global.TowerUnlocks[i][1] = true
	}
	game_end()
}

if keyboard_check(vk_control) && keyboard_check_pressed(ord("H"))
{
	show_debug_overlay(!is_debug_overlay_open())
	global.stars = 1000
}
//if keyboard_check_pressed(vk_shift)
//{
//	camPosId++
//	if camPosId >= array_length(CamPosArr)
//	{
//		camPosId = 0
//	}
//	Obj_Cam.TgX = CamPosArr[camPosId][0]
//	Obj_Cam.TgY = CamPosArr[camPosId][1]
//}



for(var i = 0; i < array_length(global.TowerUnlocks); i++)
{
	if global.TowerUnlocks[i][1]
	{
		if !array_contains(global.array_items, global.TowerUnlocks[i][0])
		{
			array_push(global.array_items, global.TowerUnlocks[i][0])
		}
	}
}

//update the dragging process
//if (not update_drag)
//{
//	if (instance_exists(obj_drag_manager)) instance_destroy(obj_drag_manager);
//}
//else
//{
//	if (not instance_exists(obj_drag_manager)) instance_create_depth(0,0,depth,obj_drag_manager);
//}






#region dev tools

if keyboard_check_pressed(ord("R"))
{
	room_restart();
}

if keyboard_check_pressed(vk_escape)
{
	game_restart()
}

if keyboard_check_pressed(ord("N")) and room_next(room) != -1
{
	room_goto_next()
}

if keyboard_check_pressed(ord("P")) and room_previous(room) != -1
{
	room_goto_previous()
}

if keyboard_check_pressed(ord("M"))
{
	room_goto(rm_menu)
}

#endregion


// controling the camera targets
if keyboard_check_pressed(vk_shift)
{
	//if (camera_target != noone) camera_target.can_move = false;

	order ++;
	if (order == array_length(global.array_ships)) order = 0;
	
	
	if (global.array_ships[order] != undefined) 
	{
		obj_camera.camera_target = global.array_ships[order]
		//camera_target.can_move = true;
	}
}
ex_code_step();
