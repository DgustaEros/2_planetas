if (global.em_dialogo) exit;
x = obj_player.x;
y = obj_player.y - 11;

if (keyboard_check_pressed(vk_space) && obj_player.toca_chao && global.pulo > 0) 
{
    invert_ima = !invert_ima;
    global.pulo--;
}

var target = invert_ima ? -1 : 1;

image_yscale = lerp(image_yscale, target, 0.1);

if (abs(image_yscale - target) < 0.01)
{
    image_yscale = target;
}

// virar esquerda/direita automático
if (obj_player.velh != 0)
{
    image_xscale = sign(obj_player.velh);
    bob_timer += bob_speed;

    //inclinação andando
    angulo_walk = sin(bob_timer) * 1.8;
}
else
{
    bob_timer = 0;

    // volta suave pro zero
    angulo_walk = lerp(angulo_walk, 0, 0.3);
}

