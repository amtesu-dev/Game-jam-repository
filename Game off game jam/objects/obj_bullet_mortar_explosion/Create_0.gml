

dmg = 1

with obj_dudes_parent
{
	if place_meeting(x, y, other)
	{
		func_deal_dmg(other.dmg, id)	
	}
}
