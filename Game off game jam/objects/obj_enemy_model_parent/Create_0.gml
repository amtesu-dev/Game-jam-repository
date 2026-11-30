event_inherited();


enum MOVE_DIR
{
	UP,
	DOWN,
	LEFT,
	RIGHT
}

// Keep the existing tower and bullet code compatible with this enemy family.
move_speed = max(0, move_speed);
speed = 0;
spd = move_speed;
hp = max(1, max_health);
hp_max = hp;
added_points = reward_points;

route_id = -1;
route_points = [];
path_point_index = 0;
goal_target = noone;
tower_attack_timer = 0;
tower_target = noone;
attack_target = noone;
attack_animation_active = false;
attack_sprite = noone;
attack_visual_scale = 1;
attack_animation_fps = 15;
attack_projectile_speed = 5;
attack_projectile_offset = 24;

find_goal_target = function() {
    if (instance_number(obj_ship) > 0) {
        return instance_nearest(x, y, obj_ship);
    }

    if (instance_number(obj_base) > 0) {
        return instance_nearest(x, y, obj_base);
    }

    return noone;
};

find_nearest_tower = function() {
    var _nearest_tower = noone;
    var _nearest_distance = 1000000000;
    var _tower_count = instance_number(obj_tower_parent);

    for (var _i = 0; _i < _tower_count; _i++) {
        var _tower = instance_find(obj_tower_parent, _i);
        if (!instance_exists(_tower)) continue;
        if (variable_instance_exists(_tower, "hp") && _tower.hp <= 0) continue;

        var _distance = point_distance(x, y, _tower.x, _tower.y);
        if (_distance < _nearest_distance) {
            _nearest_distance = _distance;
            _nearest_tower = _tower;
        }
    }

    return _nearest_tower;
};

apply_damage_to = function(_target, _amount) {
    if (!instance_exists(_target)) return;

    var _safe_damage = max(0, _amount);
    if (_safe_damage <= 0) return;

    if (variable_instance_exists(_target, "hp")) {
        _target.hp = max(0, _target.hp - _safe_damage);
    } else if (variable_instance_exists(_target, "health")) {
        _target.health = max(0, _target.health - _safe_damage);
    } else {
        if (!variable_instance_exists(_target, "enemy_damage_received")) {
            _target.enemy_damage_received = 0;
        }
        _target.enemy_damage_received += _safe_damage;
    }
};

reach_goal = function(_goal) {
    if (instance_exists(_goal)) {
        apply_damage_to(_goal, goal_damage);
    }

    // Reaching the goal is a leak, not a kill, so it does not grant a reward.
    reward_points = 0;
    added_points = 0;
    instance_destroy();
};

attack_nearest_tower = function() {
    var _nearest_tower = noone;
    var _nearest_distance = tower_attack_range;
    var _tower_count = instance_number(obj_tower_parent);

    for (var _i = 0; _i < _tower_count; _i++) {
        var _tower = instance_find(obj_tower_parent, _i);
        if (!instance_exists(_tower)) continue;

        if (variable_instance_exists(_tower, "hp") && _tower.hp <= 0) continue;

        var _distance = point_distance(x, y, _tower.x, _tower.y);
        if (_distance <= _nearest_distance) {
            _nearest_distance = _distance;
            _nearest_tower = _tower;
        }
    }

    return _nearest_tower;
};
