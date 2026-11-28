spawn_timer += 1;
if (spawn_timer < max(1, spawn_frames)) exit;

if (instance_number(obj_enemy_model_parent) >= max_alive) {
    spawn_timer = max(1, spawn_frames);
    exit;
}

var _route_id = choose_route();
if (_route_id < 0) {
    spawn_timer = max(1, spawn_frames);
    exit;
}

var _route_points = get_route_points(_route_id);
var _enemy_object = enemy_object;
if (random_enemy_type) {
    _enemy_object = choose(
        obj_dude_enemy_regular,
        obj_dude_enemy_fastandeweak,
        obj_dude_enemy_tank,
        obj_dude_enemy_dps
    );
}

var _enemy = instance_create_layer(x, y, layer, _enemy_object);
if (instance_exists(_enemy)) {
    _enemy.route_id = _route_id;
    _enemy.route_points = _route_points;
    _enemy.path_point_index = 0;
    spawn_timer = 0;
    spawned_total += 1;
}
