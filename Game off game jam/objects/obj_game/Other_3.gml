ini_open(global.saveINI)
ini_write_real("val", "stars", global.stars)
for(var i = 0; i < array_length(global.TowerUnlocks); i++)
{
	ini_write_real("towers", global.TowerUnlocks[i][4], global.TowerUnlocks[i][1])
}
ini_close()