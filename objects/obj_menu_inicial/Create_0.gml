window_set_cursor(cr_default); 
menu_inicial = ["jogar", "opções","creditos", "sair"];
esc[array_length(menu_inicial)- 1] = 0

for(var _i =0; _i < array_length(esc); _i++)
{
    esc[_i] = 1;
}
toca_som = function ()
{
    var s = audio_play_sound(snd_impacto, 1, false);

       if (s != -1)
       {
           audio_sound_pitch(s, random_range(0.6, 1.1));
       }
}