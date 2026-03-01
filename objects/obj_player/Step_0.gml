if(keyboard_check_pressed(ord("R")))
{
   
    room_restart();
    global.bala = 0;
    global.pulo = 0;
    global.em_dialogo =false;
}
if (global.em_dialogo) exit;

if(keyboard_check_pressed(vk_f11))
{
    //pegando se a tela ta cheia
    var _full = window_get_fullscreen()
    
    //fazendo ela fica em tela cheia ou tela pequena
    window_set_fullscreen(!_full)
} 
chao_ant = chao;
aplica_vel();
movimento();
if (!chao_ant && chao)
{
    if(!primeira_queda)
    {
    // RODA UMA VEZ quando toca o chão
    screenshake(8) 
    var s = audio_play_sound(snd_impacto, 1, false);
    if (s != -1)
    {
        audio_sound_pitch(s, random_range(0.6, 1.1));
    }
    }
    primeira_queda = false;
    var spr = obj_sprite_player;

    if (instance_exists(spr))
    {
        var px = spr.bbox_left + (spr.bbox_right - spr.bbox_left) * 0.5;
        var py;

        if (spr.image_yscale > 0)
            py = spr.bbox_bottom; // gravidade normal
        else
            py = spr.bbox_top;    // gravidade invertida

        var obj = instance_create_layer(px, py, layer, obj_poeira);

         // copiar a inversão do sprite
         obj.image_yscale = spr.image_yscale;
    }
}


move_camera()
// só ativa na room específica
// verifica se está encostando em um npc
var _npc = instance_place(x, y, obj_npc);

if (_npc != noone)
{
    if (!instance_exists(obj_dialogo))
    {
        var _dlg = instance_create_layer(0, 0, layer, obj_dialogo);
        _dlg.dialogo = _npc.dialogo;
    }
}