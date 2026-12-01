/*
draw_self();
if (waves_enabled) {
    var _status = "WAVE " + string(wave_number);
    var _total_spawned = wave_spawned;
    var _total_target = wave_target;
    var _shared_timer = wave_timer;

    if (variable_global_exists("wave_manager")
        && is_struct(global.wave_manager)
        && global.wave_manager.room_id == room) {
        _total_spawned = global.wave_manager.spawned;
        _total_target = global.wave_manager.target;
        _shared_timer = global.wave_manager.timer;
    }

    if (wave_state == 0) _status = "WAVES READY";
    else if (wave_state == 1) _status += "  SPAWNER " + string(wave_spawned) + "/" + string(wave_target)
        + "  TOTAL " + string(_total_spawned) + "/" + string(_total_target);
    else if (wave_state == 2) _status += "  CLEAR ENEMIES  " + string(_total_spawned) + "/" + string(_total_target);
    else if (wave_state == 3) _status += "  NEXT IN " + string(ceil(_shared_timer / room_speed));
    else if (wave_state == 4) _status = "WAVES COMPLETE";

    draw_text(x + 12, y - 12, _status);
} else {
    draw_text(x + 12, y - 12, "SPAWNER: ENDLESS");
}
