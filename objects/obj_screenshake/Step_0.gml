//tremendo a tela
//alterando a posição x e y do viewport com base no valor do treme
if (treme > 0)
{
    shake_x = random_range(-treme, treme);
    shake_y = random_range(-treme, treme);

    treme *= 0.9;

    if (treme < 0.1)
        treme = 0;
}
else
{
    shake_x = 0;
    shake_y = 0;
}