if (hp <= 0) {
    instance_destroy();
    exit;
}

if (tower_attack_timer > 0) {
    tower_attack_timer -= 1;
}

if (!instance_exists(goal_target)) {
    goal_target = find_goal_target();
}

if (instance_exists(goal_target)) {
    var _goal_distance = point_distance(x, y, goal_target.x, goal_target.y);
    if (_goal_distance <= goal_reach_distance) {
        reach_goal(goal_target);
        exit;
    }
}

// Enemies with a firing sprite stop in range, play it, then launch a projectile.
var _attack_target = noone;
if (tower_damage > 0) {
    _attack_target = attack_nearest_tower();
}

if (attack_animation_active) {
    if (instance_exists(attack_target)) {
        direction = point_direction(x, y, attack_target.x, attack_target.y);
        image_angle = direction - 180;
        image_xscale = attack_visual_scale;
    }

    if (image_index >= image_number - 1) {
        if (instance_exists(attack_target)) {
            var _projectile = instance_create_layer(
                x + lengthdir_x(attack_projectile_offset, direction),
                y + lengthdir_y(attack_projectile_offset, direction),
                layer,
                obj_projectileenemy
            );

            if (instance_exists(_projectile)) {
                _projectile.target_id = attack_target;
                _projectile.damage = tower_damage;
                _projectile.projectile_speed = attack_projectile_speed;
            }
        }

        attack_animation_active = false;
        attack_target = noone;
        tower_attack_timer = max(1, tower_attack_frames);
        image_speed = 1;
    }
    exit;
}

if (instance_exists(_attack_target) && tower_attack_timer <= 0 && attack_sprite != noone) {
    attack_target = _attack_target;
    attack_animation_active = true;
    sprite_index = attack_sprite;
    image_index = 0;
    image_speed = max(0.01, attack_animation_fps / max(1, room_speed));
    direction = point_direction(x, y, attack_target.x, attack_target.y);
    image_angle = direction - 180;
    image_xscale = attack_visual_scale;
    exit;
}

var _point_count = array_length(route_points);
if (path_point_index < _point_count) {
    var _point = route_points[path_point_index];
    var _point_distance = point_distance(x, y, _point.x, _point.y);

    if (_point_distance <= max(2, move_speed)) {
        x = _point.x;
        y = _point.y;
        path_point_index += 1;
    } else {
        direction = point_direction(x, y, _point.x, _point.y);

        if (image_follow_dir) image_angle = direction;
        x += lengthdir_x(move_speed, direction);
        y += lengthdir_y(move_speed, direction);
    }
} else if (instance_exists(goal_target)) {
    direction = point_direction(x, y, goal_target.x, goal_target.y);
    if (image_follow_dir) image_angle = direction;

    var _travel_distance = min(move_speed, point_distance(x, y, goal_target.x, goal_target.y));
    x += lengthdir_x(_travel_distance, direction);
    y += lengthdir_y(_travel_distance, direction);
}
