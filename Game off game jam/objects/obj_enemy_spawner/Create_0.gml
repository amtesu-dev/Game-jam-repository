spawn_timer = 0;
last_route_offset = -1;
spawned_total = 0;
f_id = max(0, floor(f_id));
route_owner_id = 0;

// Infinite waves and progressive size multiplier
waves_enabled = true;
wave_limit = 0; // 0 = infinita
wave_size_multiplier = 1.1;

wave_plan = [];
wave_number = 1;
wave_spawned = 0;
wave_target = 0;
wave_state = 0;
wave_timer = 0;
wave_local_token = -1;
wave_slot = 0;
wave_quota = 0;

get_wave_size = function(_wave) {
    var _index = max(0, floor(_wave) - 1);
    var _plan_length = array_length(wave_plan);

    if (_index < _plan_length) {
        return max(0, floor(wave_plan[_index]));
    }

    var _growth_steps = max(0, floor(_wave) - 1);
    var _base_size = max(0, floor(wave_start_count));

    if (_plan_length > 0) {
        _base_size = max(0, floor(wave_plan[_plan_length - 1]));
        _growth_steps = max(0, floor(_wave) - _plan_length);
    }

    _base_size += _growth_steps * max(0, floor(wave_growth));
    var _multiplier = max(0, wave_size_multiplier);

    return max(0, floor(_base_size * power(_multiplier, _growth_steps)));
};

get_wave_spawn_interval = function(_wave) {
    var _interval = spawn_frames
        - (max(0, floor(_wave) - 1) * max(0, wave_spawn_speedup));

    return max(
        max(1, wave_min_spawn_frames),
        floor(_interval)
    );
};

count_wave_enemies = function(_wave_token) {
    var _active = 0;
    var _count = instance_number(obj_enemy_model_parent);

    for (var _i = 0; _i < _count; _i++) {
        var _enemy = instance_find(obj_enemy_model_parent, _i);
        if (!instance_exists(_enemy)) continue;

        if (variable_instance_exists(_enemy, "wave_global_token")
            && _enemy.wave_global_token == _wave_token) {
            _active += 1;
        }
    }

    return _active;
};

get_route_points = function(_route_id) {
    var _points = [];
    var _node_count = instance_number(obj_flexiblepath);

    for (var _i = 0; _i < _node_count; _i++) {
        var _node = instance_find(obj_flexiblepath, _i);

        if (!instance_exists(_node) || _node.route_id != _route_id)
            continue;

        var _route_distance = 0;

        if (variable_instance_exists(_node, "route_distance")) {
            _route_distance = _node.route_distance;
        }

        var _insert_index = array_length(_points);

        array_push(_points, {
            x: _node.x,
            y: _node.y,
            order: _node.point_order,
            distance: _route_distance
        });

        while (_insert_index > 0) {
            var _previous = _points[_insert_index - 1];
            var _current = _points[_insert_index];
            var _swap = false;

            if (_previous.order > _current.order) {
                _swap = true;
            } else if (_previous.order == _current.order) {
                if (_previous.distance > _current.distance) {
                    _swap = true;
                } else if (_previous.distance == _current.distance) {
                    if (_previous.y > _current.y
                        || (_previous.y == _current.y
                        && _previous.x > _current.x)) {
                        _swap = true;
                    }
                }
            }

            if (!_swap) break;

            _points[_insert_index - 1] = _current;
            _points[_insert_index] = _previous;
            _insert_index -= 1;
        }
    }

    return _points;
};

distance_to_segment = function(_px, _py, _ax, _ay, _bx, _by) {
    var _dx = _bx - _ax;
    var _dy = _by - _ay;
    var _length_squared = (_dx * _dx) + (_dy * _dy);

    if (_length_squared <= 0) {
        return point_distance(_px, _py, _ax, _ay);
    }

    var _projection =
        (((_px - _ax) * _dx) + ((_py - _ay) * _dy))
        / _length_squared;

    _projection = clamp(_projection, 0, 1);

    var _closest_x = _ax + (_projection * _dx);
    var _closest_y = _ay + (_projection * _dy);

    return point_distance(_px, _py, _closest_x, _closest_y);
};

get_route_tower_pressure = function(_points) {
    if (!avoid_tower_coverage) return 0;

    var _score = 0;
    var _tower_count = instance_number(obj_tower_parent);
    var _point_count = array_length(_points);

    for (var _tower_index = 0;
         _tower_index < _tower_count;
         _tower_index++) {
        var _tower = instance_find(obj_tower_parent, _tower_index);

        if (!instance_exists(_tower)) continue;

        var _range = 120;

        if (variable_instance_exists(_tower, "radius")) {
            _range = max(1, _tower.radius);
        }

        var _nearest_distance = 1000000000;

        for (var _segment_index = 0;
             _segment_index < _point_count - 1;
             _segment_index++) {
            var _start = _points[_segment_index];
            var _finish = _points[_segment_index + 1];

            var _distance = distance_to_segment(
                _tower.x,
                _tower.y,
                _start.x,
                _start.y,
                _finish.x,
                _finish.y
            );

            _nearest_distance = min(_nearest_distance, _distance);
        }

        if (_nearest_distance <= _range) {
            var _damage_per_shot = 1;

            if (variable_instance_exists(_tower, "bullet_dmg")) {
                _damage_per_shot = max(0, _tower.bullet_dmg);
            }

            var _frames_per_shot = room_speed;

            if (variable_instance_exists(_tower, "shoot_frames")) {
                _frames_per_shot = max(1, _tower.shoot_frames);
            }

            var _damage_per_second =
                _damage_per_shot * room_speed / _frames_per_shot;

            var _coverage = 1 - (_nearest_distance / _range);

            _score += max(0.1, _damage_per_second) * _coverage;
        }
    }

    return _score;
};

get_route_tower_count = function(_points) {
    var _covered_towers = 0;
    var _tower_count = instance_number(obj_tower_parent);
    var _point_count = array_length(_points);

    for (var _tower_index = 0;
         _tower_index < _tower_count;
         _tower_index++) {
        var _tower = instance_find(obj_tower_parent, _tower_index);

        if (!instance_exists(_tower)) continue;

        if (variable_instance_exists(_tower, "hp")
            && _tower.hp <= 0) continue;

        var _range = 120;

        if (variable_instance_exists(_tower, "radius")) {
            _range = max(1, _tower.radius);
        }

        var _nearest_distance = 1000000000;

        for (var _segment_index = 0;
             _segment_index < _point_count - 1;
             _segment_index++) {
            var _start = _points[_segment_index];
            var _finish = _points[_segment_index + 1];

            _nearest_distance = min(
                _nearest_distance,
                distance_to_segment(
                    _tower.x,
                    _tower.y,
                    _start.x,
                    _start.y,
                    _finish.x,
                    _finish.y
                )
            );
        }

        if (_nearest_distance <= _range) {
            _covered_towers += 1;
        }
    }

    return _covered_towers;
};

get_route_traffic = function(_route_id) {
    var _traffic = 0;
    var _enemy_count = instance_number(obj_enemy_model_parent);

    for (var _i = 0; _i < _enemy_count; _i++) {
        var _enemy = instance_find(obj_enemy_model_parent, _i);

        if (!instance_exists(_enemy)) continue;

        if (variable_instance_exists(_enemy, "route_id")
            && _enemy.route_id == _route_id) {
            _traffic += 1;
        }
    }

    return _traffic;
};

choose_route = function() {
    var _route_total = max(1, floor(route_count));
    var _start_offset = (last_route_offset + 1) mod _route_total;
    var _best_offset = -1;
    var _best_route_id = -1;
    var _best_score = 1000000000;

    for (var _scan = 0;
         _scan < _route_total;
         _scan++) {
        var _offset = (_start_offset + _scan) mod _route_total;
        var _route_id = first_route_id + _offset;
        var _points = get_route_points(_route_id);

        if (array_length(_points) < 2) continue;

        var _tower_pressure = get_route_tower_pressure(_points);
        var _traffic = get_route_traffic(_route_id);

        var _score =
            (_tower_pressure * max(0, tower_pressure_weight))
            + (_traffic * max(0, traffic_weight));

        if (_score < _best_score) {
            _best_score = _score;
            _best_offset = _offset;
            _best_route_id = _route_id;
        }
    }

    if (_best_offset >= 0) {
        last_route_offset = _best_offset;
    }

    return _best_route_id;
};

choose_psychopath_route = function() {
    var _route_total = max(1, floor(route_count));
    var _start_offset = (last_route_offset + 1) mod _route_total;
    var _best_offset = -1;
    var _best_route_id = -1;
    var _most_towers = -1;
    var _least_traffic = 1000000000;

    for (var _scan = 0;
         _scan < _route_total;
         _scan++) {
        var _offset = (_start_offset + _scan) mod _route_total;
        var _route_id = first_route_id + _offset;
        var _points = get_route_points(_route_id);

        if (array_length(_points) < 2) continue;

        var _tower_count = get_route_tower_count(_points);
        var _traffic = get_route_traffic(_route_id);

        if (_tower_count > _most_towers
            || (_tower_count == _most_towers
            && _traffic < _least_traffic)) {
            _most_towers = _tower_count;
            _least_traffic = _traffic;
            _best_offset = _offset;
            _best_route_id = _route_id;
        }
    }

    if (_best_offset >= 0) {
        last_route_offset = _best_offset;
    }

    return _best_route_id;
};