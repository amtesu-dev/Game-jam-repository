
global.wave_manager = {
	room_id: room,
	number: 0,
	state: 0,
	timer: 0,
	target: 0,
	spawned: 0,
	token: 0,
	spawner_count: 0,
	leader_id: noone,
	routes_configured: false
};

if room = rm_menu
{
	track = audio_play_sound(ostMenu, 1, true, 0.5, 0, 1)
}

else
{
}

ex_code_room_start();

if (room != rm_menu)
{
	array_foreach(arr_rm_start_objects,function(_obj)
	{
		if (not instance_exists(_obj))
		{
			instance_create_depth(0,0,depth,_obj);
		}
		show_debug_message(string(instance_number(_obj)) + string(_obj))

	})

}


//if (room == rm_lvl_layout or rm_lvl_1 or rm_lvl_test)
//{
//	if ( global.array_ships[order] != undefined) 
//	{
//		obj_camera.camera_target = global.array_ships[order]
//		//camera_target.can_move = true;
//	}
//}
