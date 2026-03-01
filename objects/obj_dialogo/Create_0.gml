dialogo = noone;
indice = 0;
pag = 0;
som_timer = 0;
global.em_dialogo = true;
cria_dialogo = function(_dialogo)
{
    if (_dialogo == noone) exit;

    var _gui_w = display_get_gui_width();
    var _gui_h = display_get_gui_height();

    var _spr_w = sprite_get_width(spr_caixa_txt);
    var _spr_h = sprite_get_height(spr_caixa_txt);
    //em algum lugar eu coloquei a cor pra preto e esqueci de reseta kkkkkkk
    draw_set_color(c_white)
    draw_set_font(fnt_dialogo);

    // escala da caixa
    var _escala_x = _gui_w / _spr_w;
    var _escala_y = (_gui_h * 0.3) / _spr_h;

    var _yy = _gui_h - (_spr_h * _escala_y);
    var _margem = string_height("I");

    // TEXTO
    var _txt = _dialogo.texto[pag];
    var _txt_atual = string_copy(_txt, 1, indice);
    var _txt_tam = string_length(_txt);
    var _txt_vel = _dialogo.txt_vel;

    // RETRATO
    var _retrato = _dialogo.retrato[pag];

    var _restrato_h = (_gui_h * .2) / sprite_get_height(_retrato);
    var _ret_larg = _restrato_h * sprite_get_height(_retrato);
    var _ret_y = _yy + ((_restrato_h * sprite_get_height(_retrato)) / 4);

    // LADO
    var _lado_esquerdo = true;

    if (_retrato == spr_rosto_astronalta)
    {
        _lado_esquerdo = false;
    }

    var _ret_x;
    var _texto_x;

    if (_lado_esquerdo)
    {
        _ret_x = _margem * 2;
        _texto_x = _margem + _ret_larg;
    }
    else
    {
        _ret_x = _gui_w - _ret_larg - (_margem * 2);
        _texto_x = _margem;
    }

    var _largura_texto = _gui_w - (_margem * 3) - _ret_larg;

    // CONTROLE DE AVANÇO
    var _qtd_pag = array_length(_dialogo.texto) - 1;

    if (keyboard_check_pressed(vk_space))
    {
        if (indice < _txt_tam)
        {
            indice = _txt_tam;
        }
        else if (pag < _qtd_pag)
        {
            pag++;
            indice = 0;
        }
        else
        {
            global.em_dialogo = false;
            instance_destroy();
        }
    }

    // DIGITAÇÃO + SOM
    if (indice < _txt_tam)
    {
        indice += _txt_vel;
        som_timer++;

        if (som_timer > 4)
        {
            var _letra = string_char_at(_txt, floor(indice));

            if (_letra != " ")
            {
                var _som = _dialogo.som[pag];
                audio_play_sound(_som, 1, false);
            }

            som_timer = 0;
        }
    }

    // DESENHA CAIXA
    draw_sprite_ext(
        spr_caixa_txt,
        0,
        0,
        _yy,
        _escala_x,
        _escala_y,
        0,
        c_white,
        0.8
    );

    // DESENHA RETRATO
    draw_sprite_ext(
        _retrato,
        0,
        _ret_x,
        _ret_y,
        _restrato_h,
        _restrato_h,
        0,
        c_white,
        1
    );

    // DESENHA TEXTO
    draw_text_ext(
        _texto_x,
        _yy + _margem,
        _txt_atual,
        _margem,
        _largura_texto
    );
    if (floor(current_time / 600) mod 2 == 0)
   {
       draw_set_halign(fa_center);
       draw_set_valign(fa_bottom);
       draw_text(_gui_w / 2, _gui_h - 10, "Pressione ESPAÇO para pular");
       draw_set_halign(fa_left);
       draw_set_valign(fa_top);
   }

    draw_set_font(-1);
};
//
//_dlg.dialogo = _npc.dialogo;
//function montar_paginas(_dialogo)
//{
    //paginas = [];
    //
    //var _gui_w = display_get_gui_width();
    //var _gui_h = display_get_gui_height();
    //
    //var _spr_w = sprite_get_width(spr_caixa_txt);
    //var _spr_h = sprite_get_height(spr_caixa_txt);
    //
    //var _escala_y = (_gui_h * 0.3) / _spr_h;
    //var _altura_caixa = _spr_h * _escala_y;
    //
    //var _margem = string_height("I");
    //var _altura_max = _altura_caixa - (_margem * 2);
    //
    //var _largura_texto = _gui_w - 200; // margem + retrato estimado
    //
    //for (var i = 0; i < array_length(_dialogo.texto); i++)
    //{
        //var _txt = _dialogo.texto[i];
        //var _txt_quebrado = string_wordwrap(_txt, _largura_texto);
        //
        //var _linhas = string_split(_txt_quebrado, "\n");
        //
        //var _pagina = "";
        //var _altura_atual = 0;
        //
        //for (var j = 0; j < array_length(_linhas); j++)
        //{
            //var _linha = _linhas[j];
            //var _altura_linha = string_height(_linha);
            //
            //if (_altura_atual + _altura_linha > _altura_max)
            //{
                //array_push(paginas, _pagina);
                //_pagina = "";
                //_altura_atual = 0;
            //}
            //
            //_pagina += _linha + "\n";
            //_altura_atual += _altura_linha;
        //}
        //
        //if (_pagina != "")
        //{
            //array_push(paginas, _pagina);
        //}
    //}
//}
//cria_dialogo = function (_dialogo)
//{
    //var _gui_w = display_get_gui_width();
    //var _gui_h = display_get_gui_height();
    //
    //var _spr_w = sprite_get_width(spr_caixa_txt);
    //var _spr_h = sprite_get_height(spr_caixa_txt);
    //
    //draw_set_font(fnt_dialogo);
//
    //// escala da caixa
    //var _escala_x = _gui_w / _spr_w;
    //var _escala_y = (_gui_h * 0.3) / _spr_h;
//
    //var _yy = _gui_h - (_spr_h * _escala_y);
    //var _margem = string_height("I");
//
    //// retrato atual
    //var _retrato = _dialogo.retrato[pag];
//
    //// altura e largura retrato
    //var _restrato_h = (_gui_h * .2) / sprite_get_height(_retrato);
    //var _ret_larg = _restrato_h * sprite_get_height(_retrato);
    //var _ret_y = _yy + ((_restrato_h * sprite_get_height(_retrato)) / 4);
//
    //// define lado baseado no retrato
    //var _lado_esquerdo = true;
//
    //if (_retrato == spr_rosto_astronalta)
    //{
        //_lado_esquerdo = false;
    //}
//
    //var _ret_x;
    //var _texto_x;
//
    //if (_lado_esquerdo)
    //{
        //_ret_x = _margem * 2;
        //_texto_x = _margem + _ret_larg;
    //}
    //else
    //{
        //_ret_x = _gui_w - _ret_larg - (_margem * 2);
        //_texto_x = _margem;
    //}
//
    //// largura disponível para texto
    //var _largura_texto = _gui_w - (_margem * 3) - _ret_larg;
//
    //// texto atual
    //var _txt = _dialogo.texto[pag];
    //var _txt_atual = string_copy(_txt, 1, indice);
    //var _txt_tam = string_length(_txt);
    //var _txt_vel = _dialogo.txt_vel;
//
    //// som da página
    //var _som_atual = _dialogo.som[pag];
//
    //// avanço com espaço
    //var _qtd_pag = array_length(_dialogo.texto) - 1;
//
    //if (keyboard_check_pressed(vk_space))
    //{
        //if (indice < _txt_tam)
        //{
            //indice = _txt_tam;
        //}
        //else if (pag < _qtd_pag)
        //{
            //pag++;
            //indice = 0;
        //}
        //else
        //{
            //instance_destroy();
        //}
    //}
//
    //// digitação + som
    //if (indice < _txt_tam)
    //{
        //indice += _txt_vel;
        //som_timer++;
//
        //if (som_timer > 4)
        //{
            //var _letra = string_char_at(_txt, floor(indice));
//
            //if (_letra != " ")
            //{
                //var _s = audio_play_sound(_som_atual, 1, false);
                //audio_sound_pitch(_s, random_range(0.9, 1.1));
            //}
//
            //som_timer = 0;
        //}
    //}
//
    //// desenha caixa
    //draw_sprite_ext(
        //spr_caixa_txt,
        //0,
        //0,
        //_yy,
        //_escala_x,
        //_escala_y,
        //0,
        //c_white,
        //0.8
    //);
//
    //// desenha retrato
    //draw_sprite_ext(
        //_retrato,
        //0,
        //_ret_x,
        //_ret_y,
        //_restrato_h,
        //_restrato_h,
        //0,
        //c_white,
        //1
    //);
//
    //// desenha texto
    //draw_text_ext(
        //_texto_x,
        //_yy + _margem,
        //_txt_atual,
        //_margem,
        //_largura_texto
    //);
//
    //draw_set_font(-1);
//}
//
