/// CONFIG
var margem_x = 50;
var margem_y = 50;

var espacamento = 50;
var escala = 5;

var max_balas = 4; // quantidade fixa de slots


for (var i = 0; i < max_balas; i++)
{
    draw_sprite_ext(
        spr_energia,
        0,
        margem_x + (i * espacamento),
        margem_y,
        escala,
        escala,
        0,
        c_white,
        0.3 // transparente
    );
}



for (var i = 0; i < global.bala; i++)
{
    draw_sprite_ext(
        spr_energia,
        0,
        margem_x + (i * espacamento),
        margem_y,
        escala,
        escala,
        0,
        c_white,
        1 // cheio
    );
}



for (var j = 0; j < global.pulo; j++)
{
    draw_sprite_ext(
        spr_bala_grav,
        0,
        margem_x + (j * espacamento),
        margem_y + 80, // linha abaixo
        escala,
        escala,
        0,
        c_white,
        1
    );
}
for (var i = 0; i < max_balas; i++)
{
    draw_sprite_ext(
        spr_bala_grav,
        0,
        margem_x + (i * espacamento),
        margem_y +80,
        escala,
        escala,
        0,
        c_white,
        0.3 // transparente
    );
}
