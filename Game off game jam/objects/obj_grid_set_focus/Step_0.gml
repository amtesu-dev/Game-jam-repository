
var tile = instance_position(obj_maus.x,obj_maus.y,obj_grid_old)


if (tile == noone)
{
	func_set_focus(tile);
	show_debug_message(string(tile))
}
else
{
	func_clear_focus();
	show_debug_message(string(tile) + "ISN'T REAAAAAAAAAL" )

}