if (hp <= 0) {
    instance_destroy();
    exit;
}

if (tower_attack_timer > 0) {
    tower_attack_timer -= 1;
}

// Enemies attack towers that are close to the route, but keep following the route.
if (tower_damage > 0 && tower_attack_timer <= 0) {
    attack_nearest_tower();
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
