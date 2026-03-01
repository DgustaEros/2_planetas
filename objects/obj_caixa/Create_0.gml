velh = 0
velv = 0 
var _layer = layer_tilemap_get_id("tl_chao");
colisoes = [obj_chao, _layer, obj_ponte, obj_caixa]
grav = 0.2
chao = false;
chao_ant = false;
primeira_queda = true;
emitter = audio_emitter_create();
checa_chao = function ()
{
    
    if (!grav_inver)
        chao = place_meeting(x, y + 1, colisoes);
    else
        chao = place_meeting(x, y - 1, colisoes);
}

aplica_vel = function ()
{
   
   
    checa_chao();
   
    if (!chao)
    {
        if (!grav_inver)
        {
            velv += grav;   // gravidade normal (cai pra baixo)
       
        }
        else
        {
            velv -= grav;   // gravidade invertida (cai pra cima)
            
        }
    }
    else
    {
       
        velv = 0;
    }
}
movimento = function ()
{
    //usando o move and colide horizontal
    move_and_collide(velh, 0, colisoes, 12);
    //usando o move and colide vertical
    move_and_collide(0, velv, colisoes, 12);
    
    if (!chao_ant && chao)
   {
    if (!primeira_queda)
       {
           screenshake(15);
   
           audio_emitter_position(emitter, x, y, 0);
           audio_emitter_falloff(emitter, 50, 400, 1);
   
           var s = audio_play_sound_on(emitter, snd_impacto, false, 1);
   
           if (s != -1)
           {
               audio_sound_pitch(s, random_range(0.6, 1.1));
               audio_sound_gain(s, 0.4, 0);
           }
       }
   
       primeira_queda = false;
   }
}