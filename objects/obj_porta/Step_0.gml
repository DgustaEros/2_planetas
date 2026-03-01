// Começa assumindo que está aberta
aberta = true;

// Conta quantos botões existem na sala
var total = instance_number(obj_botao);
var total_time   = instance_number(obj_botao_time);

//verifdica botao vermelho
for (var i = 0; i < total; i++)
{
    var inst = instance_find(obj_botao, i);
    
    if (!inst.pressionado)
    {
        aberta = false;
    }
}

//verifica botao branco
for (var i = 0; i < total_time; i++)
{
    var inst = instance_find(obj_botao_time, i);
    
    if (!inst.pressionado)
    {
        aberta = false;
    }
}

//nao existe botao
if (total == 0 && total_time == 0)
{
    aberta = true;
}


if (aberta)
{
    image_index = 1;
   
}
else
{
    image_index = 0;
   
}
if (transicao)
{ 
    alpha_trans += 0.09;

    if (alpha_trans >= 1)
    {
        room_goto(rm);
    }
}