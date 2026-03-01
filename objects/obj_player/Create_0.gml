window_set_cursor(cr_none)
global.em_dialogo = false
global.dialogando =false

//variaveis de criacao
velh = 0;
max_velh = 2;
velv = 0;
grav = 0.2;

toca_chao = false
chao = false;
chao_ant = false;
primeira_queda = true;
instance_create_layer(x, y, layer, obj_sprite_player)
mask_index = spr_playermask




if(!instance_exists(obj_arma))
{
    instance_create_layer(x,y,"arma", obj_arma)
}
var _layer = layer_tilemap_get_id("tl_chao");
colisoes = [obj_chao, obj_caixa, _layer]


move_camera = function ()
{
    //criando as variaveis da camera
    static _gridx = 640, _gridy = 360;
    
    var _meux, _meuy;
    
    _meux = (x div _gridx) * _gridx
    _meuy = (y div _gridy) * _gridy
    
    var _camx = lerp(camera_get_view_x(view_camera[0]), _meux, 0.05)
    var _camy = lerp(camera_get_view_y(view_camera[0]), _meuy, 0.1)
    camera_set_view_pos(view_camera[0], _camx, _camy)
    
}



pega_input = function ()
{
    esq = keyboard_check(ord("A") ) or keyboard_check(vk_left)
    dir = keyboard_check(ord("D") ) or keyboard_check(vk_right)
   if (keyboard_check_pressed(vk_space) && toca_chao && global.pulo > 0)
    {  
        grav_inver = !grav_inver
        alarm[0] = 3
        
    }
}

//checa_chao = function ()
//{
    //
    //if (!grav_inver)
        //chao = place_meeting(x, y + 1, colisoes);
    //else
        //chao = place_meeting(x, y - 1, colisoes);
    //
//}
checa_chao = function ()
{
    chao = false;
    
    for (var i = 0; i < array_length(colisoes); i++)
    {
        if (!grav_inver)
        {
            if (place_meeting(x, y + 1, colisoes[i]))
            {
                chao = true;
                break;
            }
        }
        else
        {
            if (place_meeting(x, y - 1, colisoes[i]))
            {
                chao = true;
                break;
            }
        }
    }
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