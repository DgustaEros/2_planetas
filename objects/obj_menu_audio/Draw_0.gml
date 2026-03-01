draw_set_halign(fa_left);
draw_set_valign(fa_middle);

//musica
draw_set_color(c_white);

// Texto
draw_text(
    music_x - 120 * ui_scale,
    music_y + barra_altura/2,
    "Musica:"
);

// Fundo barra (contorno)
draw_rectangle(
    music_x,
    music_y,
    music_x + barra_largura,
    music_y + barra_altura,
    false
);

// Preenchimento
draw_set_color(c_red);
draw_rectangle(
    music_x,
    music_y,
    music_x + (barra_largura * global.volume_music),
    music_y + barra_altura,
    false
);



draw_set_color(c_white);


//efeitos
draw_text(
    sfx_x - 120 * ui_scale,
    sfx_y + barra_altura/2,
    "Efeitos:"
);

// Fundo barra
draw_rectangle(
    sfx_x,
    sfx_y,
    sfx_x + barra_largura,
    sfx_y + barra_altura,
    false
);

// Preenchimento
draw_set_color(c_red);
draw_rectangle(
    sfx_x,
    sfx_y,
    sfx_x + (barra_largura * global.volume_sfx),
    sfx_y + barra_altura,
    false
);






draw_set_color(c_white);

draw_text(
    fullscreen_x - 120 * ui_scale,
    fullscreen_y + fullscreen_altura/2,
    "Tela Cheia:"
);

// Texto ON / OFF
var _texto_full = "OFF";
if (window_get_fullscreen())
{
    _texto_full = "ON";
}

// pegar tamanho do texto
var _pad = 10 * ui_scale;
var _txt_w = string_width(_texto_full);
var _txt_h = string_height(_texto_full);

// ajustar tamanho do botão baseado no texto
var _btn_w = _txt_w + _pad * 2;
var _btn_h = _txt_h + _pad;

// desenhar fundo
draw_set_color(c_black);
draw_rectangle(
    fullscreen_x,
    fullscreen_y,
    fullscreen_x + _btn_w,
    fullscreen_y + _btn_h,
    false
);

// desenhar texto centralizado
draw_set_color(c_white);
draw_text(
    fullscreen_x + _pad,
    fullscreen_y + _btn_h/2,
    _texto_full
);