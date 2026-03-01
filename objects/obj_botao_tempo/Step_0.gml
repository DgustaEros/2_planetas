pressionado = place_meeting(x, y - 1, obj_player);

with (obj_ponte)
{
    botao_ativo = other.pressionado;
}
var player_em_cima = place_meeting(x, y - 1, obj_player);

if (player_em_cima && !pressionado)
{
    pressionado = true;

    with (obj_ponte)
    { 
        image_index = 1
        ativar = true;
    }
}

if (!player_em_cima)
{
    image_index = 0
    pressionado = false;
}
if(pressionado)
{
    image_index = 1
}
else
{
    image_index = 0
}