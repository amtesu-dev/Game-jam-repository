draw_self();
if (waves_enabled) {
    var _status = "WAVE " + string(wave_number);
    if (wave_state == 0) _status = "WAVES READY";
    else if (wave_state == 1) _status += "  " + string(wave_spawned) + "/" + string(wave_target);
    else if (wave_state == 2) _status += "  CLEAR ENEMIES";
    else if (wave_state == 3) _status += "  NEXT IN " + string(ceil(wave_timer / room_speed));
    else if (wave_state == 4) _status = "WAVES COMPLETE";

    draw_text(x + 12, y - 12, _status);
} else {
    draw_text(x + 12, y - 12, "SPAWNER: ENDLESS");
}
