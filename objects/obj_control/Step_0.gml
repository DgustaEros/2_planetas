if(!instance_exists(obj_player)) exit
audio_listener_position(obj_player.x, obj_player.y, 0);
audio_listener_orientation(0, 0, 1, 0, -1, 0);


//curva suave quando muda a gravidade
var target = curva_base * (obj_player.grav_inver ? -1 : 1);

curva_visual = lerp(curva_visual, target, 0.035);

if (abs(curva_visual - target) < 0.001)
{
    curva_visual = target;
}


if (shake > 0)
{
    shake *= 0.9;

    if (shake < 0.1)
        shake = 0;
}