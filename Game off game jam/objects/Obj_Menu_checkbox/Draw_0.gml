draw_self()

if point_in_rectangle(obj_maus.x, obj_maus.y, x, y, x + sprite_width, y + sprite_height)
{
	draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, 0, c_black, 0.3)
}

draw_set_font(fnt_ui)
var sc = 3
draw_text_transformed(x + sprite_width + 30, y - sc*11, name, sc, sc, 0)
draw_set_font(fnt_def)