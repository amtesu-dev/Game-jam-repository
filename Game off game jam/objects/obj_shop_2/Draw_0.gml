
draw_self();

var _spr_w = sprite_get_width(sprite_index)

//draw_sprite_stretched(spr_UI_panel,1,x - _spr_w / 2,y - _spr_w / 2,96,96);

if (item != noone)
{
	var _spr = object_get_sprite(item)
	draw_sprite(_spr,-1,x,y - 10);
	if (draw_tower)
	{
		draw_sprite(_spr,-1,obj_maus.x,obj_maus.y);
	}
	
	func_set_align(fa_center,fa_middle);
	func_draw_set(1,c_black,function()
	{
		
		var _h = y + sprite_height / 2 - 25
		//draw_text_transformed(x,y + sprite_height - 10, item_name,1.2,1.2,0);
		var _spr_h = sprite_get_height(spr_UI_gold)
		draw_sprite_stretched(spr_UI_gold,-1,x - 45,_h - 20,32,32)
		draw_text_transformed(x,_h,":" + string(item_price),1.2,1.2,0);


	})
	func_set_align(fa_left,fa_top);
}


if (state == ST_SHOP.CANNOT_SELL)
{
	draw_sprite(spr_x,-1,x,y);
}
  
