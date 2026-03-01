//draw_self()
//draw_text(x+10, y - 50, "numero de pulo " +string(global.pulo))
//draw_text(x+10, y - 60, "numero de bala " +string(global.bala) )
var bob = 0;
var squash = 1;

if (obj_player.velh != 0 && obj_player.chao && global.pulo > 0)
{
    bob = sin(bob_timer) * 1.5;
    squash = 1 - abs(sin(bob_timer)) * 0.05;
    
}

draw_sprite_ext(
    sprite_index,
    image_index,
    x,
    y + bob ,
    image_xscale * squash,   // usa direção
    image_yscale,            // usa flip vertical
    angulo_walk * image_xscale,
    c_white,
    1
);