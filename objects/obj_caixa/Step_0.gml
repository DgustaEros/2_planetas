chao_ant = chao;
aplica_vel()
movimento()




var empurrando = place_meeting(x + 1, y, obj_player) or
                 place_meeting(x - 1, y, obj_player);

if (empurrando)
{
    var tentativa = obj_player.velh;

    // só move se não tiver outra caixa no caminho
    if (!place_meeting(x + tentativa, y, obj_caixa) &&
        !place_meeting(x + tentativa, y, colisoes))
    {
        x += tentativa;
    }
}


var target = grav_inver ? -1 : 1;

image_yscale = lerp(image_yscale, target, 0.8);



