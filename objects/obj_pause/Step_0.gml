if (keyboard_check_pressed(vk_escape))
{
    paused = !paused;

    if (paused)
        instance_deactivate_all(true);
    else
        instance_activate_all();
}

if (!paused) exit;

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

var _wgui = display_get_gui_width();
var _hgui = display_get_gui_height();

draw_set_font(fnt_menu);

var base_y = _hgui/2 + menu_base_offset;
var espacamento = menu_espacamento;

// POSIÇÃO DAS BARRAS (IGUAL AO DRAW)
var music_x = _wgui/2 - barra_largura/2;
var music_y = base_y + barra_offset_music;

var sfx_x = _wgui/2 - barra_largura/2;
var sfx_y = base_y + barra_offset_sfx;




if (mouse_check_button_pressed(mb_left))
{
    if (point_in_rectangle(_mx,_my,music_x,music_y,music_x+barra_largura,music_y+barra_altura))
        arrastando_music = true;

    if (point_in_rectangle(_mx,_my,sfx_x,sfx_y,sfx_x+barra_largura,sfx_y+barra_altura))
        arrastando_sfx = true;
}

if (mouse_check_button_released(mb_left))
{
    arrastando_music = false;
    arrastando_sfx = false;
}

if (arrastando_music)
{
    var pos = clamp(_mx, music_x, music_x+barra_largura);
    global.volume_music = (pos - music_x) / barra_largura;

    if (variable_global_exists("music_id"))
        audio_sound_gain(global.music_id, global.volume_music, 0);
}

if (arrastando_sfx)
{
    var pos2 = clamp(_mx, sfx_x, sfx_x+barra_largura);
    global.volume_sfx = (pos2 - sfx_x) / barra_largura;

    audio_group_set_gain(grp_sfx, global.volume_sfx, 0);
}




for (var i = 0; i < array_length(menu_pause); i++)
{
    var texto_final = menu_pause[i];

    if (menu_pause[i] == "tela cheia")
        texto_final += window_get_fullscreen() ? " : ON" : " : OFF";

    var largura = string_width(texto_final);
    var altura  = string_height(texto_final);

    var x_texto = _wgui/2;
    var y_texto = base_y + espacamento * i;

    var left   = x_texto - largura/2;
    var right  = x_texto + largura/2;
    var top    = y_texto - altura/2;
    var bottom = y_texto + altura/2;

    if (point_in_rectangle(_mx,_my,left,top,right,bottom))
    {
        menu_index = i;

        if (mouse_check_button_pressed(mb_left))
        {
            switch(menu_pause[i])
            {
                case "Continuar":
                    paused = false;
                    instance_activate_all();
                break;

                case "Menu":
                    paused = false;
                    instance_activate_all();
                    instance_destroy();
                    room_goto(rm_menu_inicio);
                break;

                case "tela cheia":
                    window_set_fullscreen(!window_get_fullscreen());
                break;
            }
        }
    }
}