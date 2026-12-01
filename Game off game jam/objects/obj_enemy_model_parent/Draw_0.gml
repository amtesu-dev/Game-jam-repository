draw_self();

if (hp_max > 0) {
    var _health_percent = clamp((hp / hp_max) * 100, 0, 100);
    var _half_width = sprite_width * abs(image_xscale) * 0.5;
    var _bar_y = y + (sprite_height * abs(image_yscale) * 0.5) + 3;

/*    draw_healthbar(
        x - _half_width,
        _bar_y,
        x + _half_width,
        _bar_y + 4,
        _health_percent,
        c_red,
        c_gray,
        c_lime,
        0,
        true,
        false
    );

*/}
