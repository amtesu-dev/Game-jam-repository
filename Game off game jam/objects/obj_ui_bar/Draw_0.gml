var _view_w = camera_get_view_width(view_camera[0]);
draw_sprite_stretched(spr_UI_panel,0,x,y,_view_w,150);

draw_set_font(fnt_def);

func_draw_set(1,c_orange,
	function()
	{
		var coin_pos_x = x + x_border + 20,
		coin_pos_y = y + y_border
		
		draw_sprite_ext(spr_UI_gold,-1,coin_pos_x,coin_pos_y,1,1,0,c_white,1)
		var coin_w = sprite_get_width(spr_UI_gold)
		draw_text_ext_transformed
		(
			coin_pos_x + 15,
			coin_pos_y + 90,
			string(global.points),
			0,
			200,
			2,
			2, 
			0
		)
	}
)

draw_set_font(fnt_def);

// ---- Ship health bars ----
if (variable_global_exists("array_ships") && is_array(global.array_ships)) {
    var _ship_count = array_length(global.array_ships);

    if (_ship_count > 0) {
        var _start_x = x + 200;
        var _start_y = y + 18;
        var _row_w = 380;
        var _row_h = 50;
        var _row_gap = 6;
        var _col_gap = 20;
        var _bar_x_offset = 64;
        var _bar_y_offset = 26;
        var _bar_w = 240;
        var _bar_h = 16;

        // Calcula quantas colunas cabem na largura atual da view (máx. 2 linhas de 50px dentro dos 150px)
        var _avail_w = max(_row_w, _view_w - 220);
        var _max_cols = max(1, floor((_avail_w + _col_gap) / (_row_w + _col_gap)));

        draw_set_font(fnt_def);
        draw_set_halign(fa_left);
        draw_set_valign(fa_top);

        var _row_index = 0;

        for (var _ship_index = 0; _ship_index < _ship_count; _ship_index++) {
            var _ship = global.array_ships[_ship_index];
            if (_ship == undefined) continue;
            if (!instance_exists(_ship)) continue;

            var _ship_hp = 0;
            var _ship_hp_max = 1;
            if (variable_instance_exists(_ship, "hp")) _ship_hp = max(0, _ship.hp);
            if (variable_instance_exists(_ship, "hp_max")) _ship_hp_max = max(1, _ship.hp_max);

            var _hp_ratio = clamp(_ship_hp / _ship_hp_max, 0, 1);
            var _selected = instance_exists(obj_camera) && obj_camera.camera_target == _ship;

            var _col = _row_index mod _max_cols;
            var _line = _row_index div _max_cols;
            var _row_x = _start_x + (_col * (_row_w + _col_gap));
            var _top = _start_y + (_line * (_row_h + _row_gap));

            // Highlight the ship that the camera is currently following.
            if (_selected) {
                draw_set_colour(c_yellow);
                draw_set_alpha(0.16);
                draw_roundrect(_row_x - 6, _top - 4, _row_x + _row_w + 6, _top + _row_h, false);
                draw_set_alpha(1);
                draw_roundrect_ext(_row_x - 6, _top - 4, _row_x + _row_w + 6, _top + _row_h, 10, 10, true);
            }

            // Same ship icon for every row; the selected one is brighter.
            var _icon_w = sprite_get_bbox_right(spr_ship) - sprite_get_bbox_left(spr_ship);
            var _icon_h = sprite_get_bbox_bottom(spr_ship) - sprite_get_bbox_top(spr_ship);
            var _icon_scale = min(50 / max(1, _icon_w), 22 / max(1, _icon_h));
            var _icon_colour = _selected ? c_white : c_gray;
            draw_sprite_ext(
                spr_ship, 0,
                _row_x + 28, _top + 27,
                _icon_scale, _icon_scale, 0, _icon_colour, 1
            );

            var _bar_x = _row_x + _bar_x_offset;
            var _bar_y = _top + _bar_y_offset;

            // Bar background.
            draw_set_colour(c_black);
            draw_set_alpha(0.55);
            draw_rectangle(_bar_x - 2, _bar_y - 2, _bar_x + _bar_w + 2, _bar_y + _bar_h + 2, false);
            draw_set_alpha(1);

            draw_sprite_stretched_ext(spr_ui_bar, 0, _bar_x, _bar_y, _bar_w, _bar_h, c_dkgray, 1);

            // Bar fill changes colour as the hull takes damage.
            var _fill_colour = c_lime;
            if (_hp_ratio <= 0.25) _fill_colour = c_red;
            else if (_hp_ratio <= 0.5) _fill_colour = c_yellow;

            if (_hp_ratio > 0) {
                draw_sprite_stretched_ext(
                    spr_ui_bar, 0,
                    _bar_x, _bar_y,
                    max(2, _bar_w * _hp_ratio), _bar_h,
                    _fill_colour, 1
                );
            }

            // Heart marker at the end of the bar.
            draw_sprite_ext(
                spr_UI_health, 0,
                _bar_x + _bar_w + 20, _bar_y + (_bar_h / 2),
                0.24, 0.24, 0, c_white, 1
            );

            draw_set_colour(c_white);
            draw_text_transformed(_bar_x, _top + 2, "NAVIO " + string(_row_index + 1), 1.4, 1.4, 0);
            draw_text_transformed(_bar_x + 80, _top + 2, string(floor(_ship_hp)) + " / " + string(floor(_ship_hp_max)), 1.4, 1.4, 0);

            if (_selected) {
                draw_set_colour(c_yellow);
                draw_text_transformed(_bar_x + _bar_w - 46, _top + 2, "ATIVO", 1.2, 1.2, 0);
            }

            _row_index += 1;
        }

        draw_set_colour(c_white);
        draw_set_alpha(1);
        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
    }
}