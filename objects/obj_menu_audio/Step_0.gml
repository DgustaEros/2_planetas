if(keyboard_check_pressed(vk_f11))
{
    //pegando se a tela ta cheia
    var _full = window_get_fullscreen()
    
    //fazendo ela fica em tela cheia ou tela pequena
    window_set_fullscreen(!_full)
} 


// clique
if (mouse_check_button_pressed(mb_left))
{
    if (point_in_rectangle(mouse_x, mouse_y,
        music_x, music_y - 10 * ui_scale,
        music_x + barra_largura, music_y + 10 * ui_scale))
    {
        arrastando_music = true;
    }

    if (point_in_rectangle(mouse_x, mouse_y,
        sfx_x, sfx_y - 10 * ui_scale,
        sfx_x + barra_largura, sfx_y + 10 * ui_scale))
    {
        arrastando_sfx = true;
    }
}

// soltar
if (mouse_check_button_released(mb_left))
{
    arrastando_music = false;
    arrastando_sfx = false;
}

//musica
if (arrastando_music)
{
    botao_music_x = clamp(mouse_x, music_x, music_x + barra_largura);
    global.volume_music = (botao_music_x - music_x) / barra_largura;

    if (variable_global_exists("music_id"))
    {
        audio_sound_gain(global.music_id, global.volume_music, 0);
    }
}

//efeitos
if (arrastando_sfx)
{
    botao_sfx_x = clamp(mouse_x, sfx_x, sfx_x + barra_largura);
    global.volume_sfx = (botao_sfx_x - sfx_x) / barra_largura;

    audio_group_set_gain(grp_sfx, global.volume_sfx, 0);
}




if (mouse_check_button_pressed(mb_left))
{
    if (point_in_rectangle(mouse_x, mouse_y,
        fullscreen_x,
        fullscreen_y,
        fullscreen_x + fullscreen_largura,
        fullscreen_y + fullscreen_altura))
    {
        var _full = window_get_fullscreen();
        window_set_fullscreen(!_full);
    }
}