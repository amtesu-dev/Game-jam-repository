
global.grid_size = 64;
global.grid_objects = [obj_grid_old];
global.grid_snap_global = false;	// whether the dragged objects should snap in accordence to the room's grid or not

global.drag_click = true;

global.points = 0;

global.spawner_order = 0;
global.spawn_delay = 30;

global.game_levels = [rm_1]; // the room levels
global.current_game_level = 0;	// the current level

global.collect_x = 0;
global.collect_y = 0;
// the x and y position where the coins would be collected to, these values are place holders and are NOT meant to be used (probobaly, they're both 0 at the moment) 

global.array_enemies = [obj_dude_enemy_tank,obj_enemy_battleship,obj_dude_enemy_fastandeweak];

global.array_items = [];

global.array_ships = [];


//[id, unlocked, sprite]
global.TowerUnlocks = [
[obj_tower_cannon, true, spr_cannon, 0],
[obj_tower_2, false, spr_tower2, 100],
[obj_tower_mortar, false, spr_cannon, 100],
[obj_tower_harpoon, false, spr_cannon, 70],
[obj_tower_buoy, false, spr_buoy_notDamaged, 70],
]

global.stars = 400

global.mastervolume = 1

global.fullscreen = false

//[room, sprite, name]
global.Levels = [
[noone, spr_LevelThumbnail_Harbour, "Harbour"],
[noone, spr_LevelThumbnail_Shore, "Shore"],
[noone, spr_LevelThumbnail_Harbour, "Open Seas"],
[noone, spr_LevelThumbnail_Harbour, "Rocky Shore"],
[noone, spr_LevelThumbnail_Harbour, "Dark Castle"],
]