if keyboard_check_pressed(vk_anykey) && goTimer <= 0
{
	room_goto(rm_menu)
	global.stars += starsGained
}

goTimer--