//variaveis de criacao
velh = 0;
max_velh = 2;
velv = 0;
grav = 0.2;
grav_inver = false
toca_chao = false
instance_create_layer(x, y, layer, obj_sprite_player)
mask_index = spr_playermask

//com qm eu vou colidi
colisoes = [obj_chao]

pega_input = function ()
{
    esq = keyboard_check(ord("A"))
    dir = keyboard_check(ord("D"))
   if (keyboard_check_pressed(vk_space) && toca_chao)
    {  
        grav_inver = !grav_inver
    }
}

checa_chao = function ()
{
    
    if (!grav_inver)
        chao = place_meeting(x, y + 1, colisoes);
    else
        chao = place_meeting(x, y - 1, colisoes);
}

aplica_vel = function ()
{
   
    pega_input();
    checa_chao();
    velh = (dir - esq) * max_velh;
    //if(velh != 0) image_xscale = lerp(image_xscale,sign(velh), 0.1)
   
    if (!chao)
    {
        if (!grav_inver)
        {
            velv += grav;   // gravidade normal (cai pra baixo)
       
        }
        else
        {
            velv -= grav;   // gravidade invertida (cai pra cima)
            
        }
    }
    else
    {
        toca_chao = true
        velv = 0;
    }
}

movimento = function ()
{
    //usando o move and colide horizontal
    move_and_collide(velh, 0, colisoes, 12);
    //usando o move and colide vertical
    move_and_collide(0, velv, colisoes, 12);
}