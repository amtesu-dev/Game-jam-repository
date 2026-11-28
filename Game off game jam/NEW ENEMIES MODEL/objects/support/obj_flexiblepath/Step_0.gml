if (!draw_route) exit;

var _next_node = noone;
var _next_order = 1000000000;
var _node_count = instance_number(obj_flexiblepath);

for (var _i = 0; _i < _node_count; _i++) {
    var _node = instance_find(obj_flexiblepath, _i);
    if (!instance_exists(_node) || _node.id == id) continue;
    if (_node.route_id != route_id || _node.point_order <= point_order) continue;

    if (_node.point_order < _next_order) {
        _next_order = _node.point_order;
        _next_node = _node;
    }
}

if (instance_exists(_next_node)) {
    image_angle = point_direction(x, y, _next_node.x, _next_node.y);
}
