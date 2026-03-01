persistent = true;

if (!audio_group_is_loaded(grp_sfx))
{
    audio_group_load(grp_sfx);
}
// cria volumes se não existirem
if (!variable_global_exists("volume_music"))
{
    global.volume_music = 0.4;
}

if (!variable_global_exists("volume_sfx"))
{
    global.volume_sfx = 0.4;
}

// toca música e guarda ID global
if (!variable_global_exists("music_id") || !audio_is_playing(snd_musica))
{
    global.music_id = audio_play_sound(snd_musica, 1, true);
}

// aplica volumes
audio_sound_gain(global.music_id, global.volume_music, 0);
audio_group_set_gain(grp_sfx, global.volume_sfx, 0);