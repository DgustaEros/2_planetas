
ui_scale = 2; 


if (!variable_global_exists("volume_music"))
{
    global.volume_music = 0.4;
}

if (!variable_global_exists("volume_sfx"))
{
    global.volume_sfx = 0.4;
}

//tamanho
barra_largura = 400 * ui_scale;
barra_altura = 8 * ui_scale;

//posiçao
music_x = x + 150 * ui_scale;
music_y = y + 40 * ui_scale;

sfx_x = x + 150 * ui_scale;
sfx_y = y + 100 * ui_scale;

//botoes
botao_music_x = music_x + (barra_largura * global.volume_music);
botao_sfx_x   = sfx_x   + (barra_largura * global.volume_sfx);

//controle
arrastando_music = false;
arrastando_sfx   = false;




fullscreen_x = x + 150 * ui_scale;
fullscreen_y = y + 160 * ui_scale;

fullscreen_largura = 200 * ui_scale;
fullscreen_altura  = 30 * ui_scale;