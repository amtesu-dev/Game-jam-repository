event_inherited()

if keyboard_check_pressed(vk_enter)
{
	hp --
}

if ((hp / hp_max) * 100 >= 70)  
{
	sprite_index = spr_buoy_notDamaged
}
if ((hp / hp_max) * 100 <= 50)
{
	sprite_index = spr_buoy_vDamaged
}
else if ((hp / hp_max) * 100 <= 30 )
{
	sprite_index = spr_buoy_slDamaged
}