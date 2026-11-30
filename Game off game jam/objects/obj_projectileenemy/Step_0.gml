if (!instance_exists(target_id)) {
    instance_destroy();
    exit;
}

life_frames -= 1;
if (life_frames <= 0) {
    instance_destroy();
    exit;
}

var _distance = point_distance(x, y, target_id.x, target_id.y);
direction = point_direction(x, y, target_id.x, target_id.y);
image_angle = direction;

if (_distance <= projectile_speed + 8) {
    if (variable_instance_exists(target_id, "hp")) {
        target_id.hp = max(0, target_id.hp - max(0, damage));
    } else if (variable_instance_exists(target_id, "health")) {
        target_id.health = max(0, target_id.health - max(0, damage));
    }

    instance_destroy();
    exit;
}

x += lengthdir_x(projectile_speed, direction);
y += lengthdir_y(projectile_speed, direction);
