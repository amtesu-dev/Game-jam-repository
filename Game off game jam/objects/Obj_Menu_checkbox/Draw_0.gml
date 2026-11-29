draw_self()

if point_in_rectangle(mouse_x, mouse_y, x, y, x + sprite_width, y + sprite_height)
{
	draw_sprite_ext(sprite_index, image_index, x, y, 1, 1, 0, c_black, 0.3)
}

draw_set_font(fnt_ui)
var sc = 3
draw_text_transformed(x + sprite_get_width(sprite_index) + 30, y - sc*11, name, sc, sc, 0)
draw_set_font(fnt_def)