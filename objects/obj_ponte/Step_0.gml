
if (!instance_exists(obj_player)) exit;
if(estado == "esperando" or estado = "contando")
{
    image_index = 1
}
else {
	image_index = 0
}
var _p = instance_find(obj_player, 0);

switch (estado)
{
    case "parado":
    {
        if (botao_ativo)
        {
            alvo_y = _p.y +2; // trava altura
            estado = "subindo";
        }
    }
    break;


    case "subindo":
    {
        if (y > alvo_y)
        {
            y -= velocidade;
        }
        else
        {
            y = alvo_y;
            estado = "esperando";
        }
    }
    break;


    case "esperando":
    {
        // enquanto botão estiver pressionado, não faz nada
        if (!botao_ativo)
        {
            tempo = 60 * 2.3; // começa contagem
            estado = "contando";
        }

        // garante que é chão enquanto estiver lá em cima
        if (!array_contains(_p.colisoes, object_index))
        {
            array_push(_p.colisoes, object_index);
        }
    }
    break;


    case "contando":
    {
        tempo--;

        if (botao_ativo)
        {
            // se voltou a pisar, cancela descida
            estado = "esperando";
        }
        else if (tempo <= 0)
        {
            estado = "descendo";
        }
    }
    break;


    case "descendo":
    {
        if (y < y_inicial)
        {
            y += velocidade;
        }
        else
        {
            y = y_inicial;
            estado = "parado";

            // remove colisão
            var novo = [];

            for (var i = 0; i < array_length(_p.colisoes); i++)
            {
                if (_p.colisoes[i] != object_index)
                {
                    array_push(novo, _p.colisoes[i]);
                }
            }

            _p.colisoes = novo;
        }
    }
    break;
}