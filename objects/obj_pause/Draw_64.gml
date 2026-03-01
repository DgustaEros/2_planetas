if (!paused) exit;

// garante que shader não afete UI
shader_reset();
gpu_set_blendmode(bm_normal);

var _wgui = display_get_gui_width();
var _hgui = display_get_gui_height();



var scale_x = _wgui / sprite_get_width(fundo);
var scale_y = _hgui / sprite_get_height(fundo);

draw_sprite_ext(fundo, 0, 0, 0, scale_x, scale_y, 0, c_white, 1);



draw_set_font(fnt_menu);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

var base_y = _hgui/2 + menu_base_offset;
var espacamento = menu_espacamento;

for (var i = 0; i < array_length(menu_pause); i++)
{
    var texto_final = menu_pause[i];

    if (menu_pause[i] == "tela cheia")
    {
        if (window_get_fullscreen())
            texto_final += " : ON";
        else
            texto_final += " : OFF";
    }

    var x_texto = _wgui/2;
    var y_texto = base_y + espacamento * i;

    draw_set_color(i == menu_index ? c_yellow : c_white);
    draw_text(x_texto, y_texto, texto_final);
}



var music_x = _wgui/2 - barra_largura/2;
var music_y = base_y + barra_offset_music;

var sfx_x = _wgui/2 - barra_largura/2;
var sfx_y = base_y + barra_offset_sfx;

// texto das barras
draw_set_halign(fa_left);
draw_set_valign(fa_middle);
draw_set_color(c_white);

draw_text(music_x - 140, music_y + barra_altura/2, "Música:");
draw_text(sfx_x - 140, sfx_y + barra_altura/2, "Efeitos:");

// fundo barras
draw_rectangle(music_x, music_y, music_x+barra_largura, music_y+barra_altura, false);
draw_rectangle(sfx_x, sfx_y, sfx_x+barra_largura, sfx_y+barra_altura, false);

// preenchimento
draw_set_color(c_red);

draw_rectangle(
    music_x,
    music_y,
    music_x + barra_largura * global.volume_music,
    music_y + barra_altura,
    false
);

draw_rectangle(
    sfx_x,
    sfx_y,
    sfx_x + barra_largura * global.volume_sfx,
    sfx_y + barra_altura,
    false
);



draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_color(c_white);

draw_sprite(
    spr_mira,
    0,
    device_mouse_x_to_gui(0),
    device_mouse_y_to_gui(0)
);