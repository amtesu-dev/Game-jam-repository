// Room Start runs after the instance creation code, so hp_max overrides from
// the room are already applied here. Start every ship with full hull health.
if (!variable_instance_exists(id, "hp_max")) hp_max = 100;
hp_max = max(1, floor(hp_max));
hp = hp_max;

if (!variable_global_exists("array_ships") || !is_array(global.array_ships)) {
    global.array_ships = [];
} else {
    // A direct room restart can leave destroyed ship IDs behind.
    for (var _i = array_length(global.array_ships) - 1; _i >= 0; _i--) {
        if (global.array_ships[_i] == undefined || !instance_exists(global.array_ships[_i])) {
            array_delete(global.array_ships, _i, 1);
        }
    }
}

array_push(global.array_ships, self);