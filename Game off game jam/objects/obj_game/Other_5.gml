

ex_code_room_end();

if (variable_global_exists("array_ships") && is_array(global.array_ships)) {
    array_resize(global.array_ships, 0);
}

track = noone