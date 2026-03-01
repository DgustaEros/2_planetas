if (place_meeting(x, y, obj_player))
{
    pressionado = true;
    tempo = tempo_max;
}

if (pressionado)
{
    tempo--;

    if (tempo <= 0)
    {
        pressionado = false;
    }
}
if(pressionado)
{
    image_index = 1;
}
else {
	image_index = 0;
}