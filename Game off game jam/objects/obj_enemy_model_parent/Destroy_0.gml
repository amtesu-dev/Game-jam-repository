if (variable_global_exists("points")) {
    global.points += reward_points;
}

if (death_snd != noone)
{
	audio_play_sound(death_snd,1,false)
}