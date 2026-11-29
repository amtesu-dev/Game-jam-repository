draw_sprite_ext(spr_menu_slider_line, 0, minValX, y, (maxValX - minValX)/sprite_get_width(spr_menu_slider_line), 1, 0, c_white, 1)
draw_self()

draw_text(minValX, y+20, variable_global_get(variable))