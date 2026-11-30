var _wave_interval = max(1, spawn_frames);
var _manager = undefined;
var _my_wave_slot = -1;
var _active_spawners = 0;
var _wave_leader = noone;

if (waves_enabled) {
    if (!variable_global_exists("wave_manager")
        || !is_struct(global.wave_manager)
        || global.wave_manager.room_id != room) {
        global.wave_manager = {
            room_id: room,
            number: 0,
            state: 0,
            timer: 0,
            target: 0,
            spawned: 0,
            token: 0,
            spawner_count: 0,
            leader_id: noone,
            routes_configured: false
        };
    }

    _manager = global.wave_manager;

    // All enabled spawners share one wave. Their slot divides the total quota.
    var _spawner_count = instance_number(obj_enemy_spawner);
    for (var _i = 0; _i < _spawner_count; _i++) {
        var _spawner = instance_find(obj_enemy_spawner, _i);
        if (!instance_exists(_spawner) || !_spawner.waves_enabled) continue;

        if (_wave_leader == noone) _wave_leader = _spawner;
        if (_spawner.id == id) _my_wave_slot = _active_spawners;
        _active_spawners += 1;
    }

    if (_active_spawners <= 0) exit;

    _manager.spawner_count = _active_spawners;
    if (!instance_exists(_manager.leader_id)
        || !_manager.leader_id.waves_enabled) {
        _manager.leader_id = _wave_leader;
    }

    // A room restart without obj_game leaves the manager alive, but the path
    // instances are new. Detect them so their route ownership is rebuilt.
    if (_manager.routes_configured) {
        var _path_count = instance_number(obj_flexiblepath);
        for (var _path_index = 0; _path_index < _path_count; _path_index++) {
            var _path = instance_find(obj_flexiblepath, _path_index);
            if (instance_exists(_path) && !variable_instance_exists(_path, "route_local_id")) {
                _manager.routes_configured = false;
                break;
            }
        }
    }

    // Configure route ownership once for this room. Each spawner owns a group
    // of local route IDs; f_id keeps those groups unique in shared path lookup.
    if (!_manager.routes_configured) {
        var _room_spawner_count = instance_number(obj_enemy_spawner);

        // Cache each spawner position so route points can be ordered from the
        // spawner outward instead of by their position in the room.
        var _owner_ids = [];
        var _owner_x = [];
        var _owner_y = [];
        var _owner_count = 0;

        for (var _route_spawner_index = 0; _route_spawner_index < _room_spawner_count; _route_spawner_index++) {
            var _room_spawner = instance_find(obj_enemy_spawner, _route_spawner_index);
            if (!instance_exists(_room_spawner)) continue;

            var _owner_id = max(0, floor(_room_spawner.f_id));
            if (_owner_id == 0) _owner_id = _route_spawner_index + 1;

            _room_spawner.route_owner_id = _owner_id;
            _room_spawner.first_route_id = (_owner_id * 100) + 1;
            _room_spawner.route_count = clamp(floor(_room_spawner.route_count), 1, 99);
            _room_spawner.last_route_offset = -1;

            var _owner_index = -1;
            for (var _owner_scan = 0; _owner_scan < _owner_count; _owner_scan++) {
                if (_owner_ids[_owner_scan] == _owner_id) {
                    _owner_index = _owner_scan;
                    break;
                }
            }

            if (_owner_index < 0) {
                _owner_index = _owner_count;
                _owner_ids[_owner_index] = _owner_id;
                _owner_x[_owner_index] = _room_spawner.x;
                _owner_y[_owner_index] = _room_spawner.y;
                _owner_count += 1;
            }
        }

        var _node_count = instance_number(obj_flexiblepath);

        // First pass: assign each point to its spawner and local route, then
        // store its distance to that spawner for deterministic ordering.
        for (var _node_index = 0; _node_index < _node_count; _node_index++) {
            var _node = instance_find(obj_flexiblepath, _node_index);
            if (!instance_exists(_node)) continue;

            var _local_route_id = _node.route_id;
            if (variable_instance_exists(_node, "route_local_id")) {
                _local_route_id = _node.route_local_id;
            } else {
                _local_route_id = max(1, floor(_local_route_id));
                _node.route_local_id = _local_route_id;
            }

            var _node_owner_id = max(0, floor(_node.f_id));
            if (_node_owner_id == 0 && _room_spawner_count > 0) {
                var _nearest_spawner = instance_find(obj_enemy_spawner, 0);
                if (instance_exists(_nearest_spawner)) {
                    var _nearest_distance = point_distance(
                        _node.x, _node.y, _nearest_spawner.x, _nearest_spawner.y
                    );
                    for (var _candidate_index = 1; _candidate_index < _room_spawner_count; _candidate_index++) {
                        var _candidate_spawner = instance_find(obj_enemy_spawner, _candidate_index);
                        if (!instance_exists(_candidate_spawner)) continue;
                        var _candidate_distance = point_distance(
                            _node.x, _node.y, _candidate_spawner.x, _candidate_spawner.y
                        );
                        if (_candidate_distance < _nearest_distance) {
                            _nearest_distance = _candidate_distance;
                            _nearest_spawner = _candidate_spawner;
                        }
                    }
                    _node_owner_id = _nearest_spawner.route_owner_id;
                }
            }

            _node.f_id = _node_owner_id;
            _node.route_id = (_node_owner_id * 100) + _local_route_id;

            var _owner_x_pos = 0;
            var _owner_y_pos = 0;
            for (var _owner_scan = 0; _owner_scan < _owner_count; _owner_scan++) {
                if (_owner_ids[_owner_scan] == _node_owner_id) {
                    _owner_x_pos = _owner_x[_owner_scan];
                    _owner_y_pos = _owner_y[_owner_scan];
                    break;
                }
            }

            _node.route_distance = point_distance(_owner_x_pos, _owner_y_pos, _node.x, _node.y);
        }

        // Second pass: if any point in a route still has point_order <= 0,
        // order the whole route from the spawner outward. This keeps orders
        // unique and stops a point from being moved to the end just because
        // it is below the others (the old top-to-bottom rule).
        for (var _node_index = 0; _node_index < _node_count; _node_index++) {
            var _node = instance_find(obj_flexiblepath, _node_index);
            if (!instance_exists(_node)) continue;
            if (variable_instance_exists(_node, "route_order_done") && _node.route_order_done) continue;

            var _route_nodes = [];
            var _route_needs_order = false;

            for (var _other_index = 0; _other_index < _node_count; _other_index++) {
                var _other_node = instance_find(obj_flexiblepath, _other_index);
                if (!instance_exists(_other_node)) continue;
                if (_other_node.f_id != _node.f_id) continue;
                if (_other_node.route_local_id != _node.route_local_id) continue;

                array_push(_route_nodes, _other_node);
                if (_other_node.point_order <= 0) _route_needs_order = true;
            }

            // Duplicate explicit orders are just as ambiguous as a zero order,
            // so auto-order the route to keep movement and the debug line equal.
            if (!_route_needs_order) {
                for (var _order_check_a = 0; _order_check_a < array_length(_route_nodes); _order_check_a++) {
                    for (var _order_check_b = _order_check_a + 1; _order_check_b < array_length(_route_nodes); _order_check_b++) {
                        if (_route_nodes[_order_check_a].point_order == _route_nodes[_order_check_b].point_order) {
                            _route_needs_order = true;
                            break;
                        }
                    }
                    if (_route_needs_order) break;
                }
            }

            if (_route_needs_order) {
                var _route_node_count = array_length(_route_nodes);
                for (var _sort_index = 1; _sort_index < _route_node_count; _sort_index++) {
                    var _current_node = _route_nodes[_sort_index];
                    var _insert_index = _sort_index - 1;

                    while (_insert_index >= 0) {
                        var _previous_node = _route_nodes[_insert_index];
                        var _swap = false;

                        if (_current_node.route_distance < _previous_node.route_distance) {
                            _swap = true;
                        } else if (_current_node.route_distance == _previous_node.route_distance) {
                            if (_current_node.y < _previous_node.y
                                || (_current_node.y == _previous_node.y
                                    && _current_node.x < _previous_node.x)) {
                                _swap = true;
                            }
                        }

                        if (!_swap) break;

                        _route_nodes[_insert_index + 1] = _previous_node;
                        _insert_index -= 1;
                    }

                    _route_nodes[_insert_index + 1] = _current_node;
                }

                for (var _order_index = 0; _order_index < _route_node_count; _order_index++) {
                    _route_nodes[_order_index].point_order = _order_index + 1;
                }
            }

            for (var _mark_index = 0; _mark_index < array_length(_route_nodes); _mark_index++) {
                _route_nodes[_mark_index].route_order_done = true;
            }
        }

        _manager.routes_configured = true;
    }

    if (_manager.state == 0 && id == _wave_leader) {
        _manager.number = 1;
        _manager.target = max(0, floor(get_wave_size(_manager.number)));
        _manager.spawned = 0;
        _manager.timer = max(0, floor(wave_start_delay_frames));
        _manager.state = 1;
        _manager.token += 1;
    }

    // Only one spawner advances the shared wave clock.
    if (id == _manager.leader_id) {
        if (_manager.state == 1) {
            if (_manager.timer > 0) {
                _manager.timer -= 1;
            } else if (_manager.spawned >= _manager.target) {
                _manager.state = 2;
            }
        } else if (_manager.state == 2) {
            if (count_wave_enemies(_manager.token) <= 0) {
                if (wave_limit > 0 && _manager.number >= wave_limit) {
                    _manager.state = 4;
                } else {
                    _manager.timer = max(0, floor(wave_intermission_frames));
                    _manager.state = 3;
                }
            }
        } else if (_manager.state == 3) {
            if (_manager.timer > 0) {
                _manager.timer -= 1;
            } else {
                _manager.number += 1;
                _manager.target = max(0, floor(get_wave_size(_manager.number)));
                _manager.spawned = 0;
                _manager.timer = 0;
                _manager.token += 1;
                _manager.state = 1;
            }
        }
    }

    wave_number = _manager.number;
    wave_state = _manager.state;
    wave_timer = _manager.timer;

    if (_manager.state == 1) {
        var _base_quota = floor(_manager.target / _active_spawners);
        var _extra_enemies = _manager.target mod _active_spawners;
        wave_quota = _base_quota + (_my_wave_slot < _extra_enemies ? 1 : 0);
    } else {
        wave_quota = 0;
    }

    if (wave_local_token != _manager.token) {
        wave_local_token = _manager.token;
        wave_spawned = 0;
        spawn_timer = 0;
    }
    wave_target = wave_quota;

    if (_manager.state != 1 || _manager.timer > 0) exit;
    if (wave_spawned >= wave_quota) exit;

    _wave_interval = get_wave_spawn_interval(_manager.number);
} else {
    // Legacy endless mode remains available by setting waves_enabled = false.
    _wave_interval = max(1, spawn_frames);
}

spawn_timer += 1;
if (spawn_timer < _wave_interval) exit;

if (instance_number(obj_enemy_model_parent) >= max_alive) {
    spawn_timer = max(1, spawn_frames);
    exit;
}

// Spawn one special enemy at the configured interval; zero disables them.
var _spawn_psychopath = (psychopath_every > 0)
    && (((spawned_total + 1) mod max(1, floor(psychopath_every))) == 0);
var _enemy_object = enemy_object;

if (_spawn_psychopath) {
    _enemy_object = obj_dude_enemy_psychopath;
} else if (random_enemy_type) {
    _enemy_object = choose(
        obj_enemy_battleship,
        obj_dude_enemy_fastandeweak,
        obj_dude_enemy_tank
    );
} else if (_enemy_object == obj_dude_enemy_psychopath) {
    _enemy_object = obj_enemy_battleship;
}

var _is_psychopath = (_enemy_object == obj_dude_enemy_psychopath);
var _route_id = -1;
if (_is_psychopath) {
    _route_id = choose_psychopath_route();
} else {
    _route_id = choose_route();
}

if (_route_id < 0) {
    spawn_timer = max(1, spawn_frames);
    exit;
}

var _route_points = get_route_points(_route_id);

var _enemy = instance_create_layer(x, y, layer, _enemy_object);
if (instance_exists(_enemy)) {
    _enemy.route_id = _route_id;
    _enemy.route_points = _route_points;
    _enemy.path_point_index = 0;
    _enemy.wave_spawner_id = id;
    if (waves_enabled) {
        _enemy.wave_global_token = _manager.token;
        _manager.spawned += 1;
        wave_spawned += 1;
    }
    spawn_timer = 0;
    spawned_total += 1;
}
