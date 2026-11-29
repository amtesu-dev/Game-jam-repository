var _wave_interval = max(1, spawn_frames);

if (waves_enabled) {
    // Start the first wave on the first Step so room-instance overrides apply.
    if (wave_state == 0) {
        wave_number = 1;
        wave_spawned = 0;
        wave_target = get_wave_size(wave_number);
        wave_timer = max(0, floor(wave_start_delay_frames));
        wave_state = 1;
        spawn_timer = 0;
    }

    if (wave_state == 4) exit;

    if (wave_state == 1) {
        if (wave_timer > 0) {
            wave_timer -= 1;
            exit;
        }

        if (wave_spawned >= wave_target) {
            wave_state = 2;
            exit;
        }

        _wave_interval = get_wave_spawn_interval(wave_number);
    } else if (wave_state == 2) {
        if (count_wave_enemies() <= 0) {
            if (wave_limit > 0 && wave_number >= wave_limit) {
                wave_state = 4;
            } else {
                wave_timer = max(0, floor(wave_intermission_frames));
                wave_state = 3;
            }
        }
        exit;
    } else if (wave_state == 3) {
        if (wave_timer > 0) {
            wave_timer -= 1;
            exit;
        }

        wave_number += 1;
        wave_spawned = 0;
        wave_target = get_wave_size(wave_number);
        wave_state = 1;
        spawn_timer = 0;

        // A zero-sized custom wave is a valid pause-only wave.
        if (wave_target <= 0) {
            wave_state = 2;
            exit;
        }
    }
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
        obj_dude_enemy_regular,
        obj_dude_enemy_fastandeweak,
        obj_dude_enemy_tank,
        obj_dude_enemy_dps
    );
} else if (_enemy_object == obj_dude_enemy_psychopath) {
    _enemy_object = obj_dude_enemy_regular;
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
    spawn_timer = 0;
    spawned_total += 1;
    if (waves_enabled) {
        wave_spawned += 1;
        if (wave_spawned >= wave_target) wave_state = 2;
    }
}
