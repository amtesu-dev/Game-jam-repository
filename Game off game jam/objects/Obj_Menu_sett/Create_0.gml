with instance_create_depth(0, 448, depth, Obj_Menu_slider)
{
	minVal = 0
	maxVal = 1
	variable = "mastervolume"
	IsGlobal = true
	
	minValXOff = 2190
	maxValXOff = 2382 
	
	name = "master volume"
}
with instance_create_depth(0, 448, depth, Obj_Menu_checkbox)
{
	variable = "fullscreen"
	IsGlobal = true
	
	XOff = 2190
	YOff = 500
	
	name = "Fullscreen"
}