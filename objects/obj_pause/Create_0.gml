persistent = true;
paused = false;
window_get_cursor()
menu_pause = ["Continuar", "Menu", "tela cheia"];
menu_index = 0;

menu_scale = 2;

// volumes padrão
if (!variable_global_exists("volume_music"))
    global.volume_music = 0.5;

if (!variable_global_exists("volume_sfx"))
    global.volume_sfx = 0.5;

// barra volume
barra_largura = 400;
barra_altura = 14;

arrastando_music = false;
arrastando_sfx = false;
fundo = spr_fundo;
menu_base_offset = -120;
menu_espacamento = 50;

barra_offset_music = 160;
barra_offset_sfx   = 210;