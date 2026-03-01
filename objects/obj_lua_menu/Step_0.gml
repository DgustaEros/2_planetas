var _w = sprite_width;
var _h = sprite_height;

// saiu pela direita
if (x > room_width + _w/2)
{
    x = -_w/2;
}

// saiu pela esquerda
if (x < -_w/2)
{
    x = room_width + _w/2;
}

// saiu por baixo
if (y > room_height + _h/2)
{
    y = -_h/2;
}

// saiu por cima
if (y < -_h/2)
{
    y = room_height + _h/2;
}
image_angle +=0.4