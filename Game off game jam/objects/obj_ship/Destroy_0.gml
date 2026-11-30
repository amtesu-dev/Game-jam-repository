if (variable_global_exists("array_ships") && is_array(global.array_ships)) {
    var _idx = array_get_index(global.array_ships, id);
    if (_idx != -1) {
        array_delete(global.array_ships, _idx, 1);
    }
}