draw_sprite_ext(spr_menu_slider_line, 0, minValX, y, (maxValX - minValX)/sprite_get_width(spr_menu_slider_line), 1, 0, c_white, 1)
draw_self()

draw_text(minValX, y+20, variable_global_get(variable))

draw_set_font(fnt_ui)
var sc = 3
draw_text_transformed(maxValX + 30, y - sc*11, name, sc, sc, 0)
draw_set_font(fnt_def)