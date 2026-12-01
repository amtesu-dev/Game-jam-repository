/*
if (draw_route) {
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
        var _route_colour = c_aqua;
        switch (route_id mod 4) {
            case 0: _route_colour = c_aqua; break;
            case 1: _route_colour = c_yellow; break;
            case 2: _route_colour = c_fuchsia; break;
            case 3: _route_colour = c_lime; break;
        }

        draw_set_colour(_route_colour);
        draw_line_width(x, y, _next_node.x, _next_node.y, 3);
        draw_set_colour(c_white);
    }
}

draw_self();
draw_text(x + 8, y - 12, string(f_id) + ":" + string(route_id mod 100) + ":" + string(point_order));
