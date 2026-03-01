//iniciando as variavei do efeito brilho no create
function inicia_efeito_brilho (_vel_bri= 0.6,_brilha_alpha = 0)
{
    brilho_x = -sprite_width; //começa na esquerda
    vel_brilho =_vel_bri //velocidae do brilho 
    brilho_alpha = _brilha_alpha; //alpha da imagem

}

//usando brilho no step do obj
function usa_brilho (_vel_bri_max = 1, _vel_bri_min = 0.6 )
{
   brilho_x += vel_brilho; //faz ir da esquerda pra direita
   
   // fade suave
   var _meio = sprite_width * 0.5; //meio do sprite
   var _dist = abs(brilho_x - _meio); //Mede a distância do brilho_x até o centro
   
   // faz com que quanto mais perto do meio mais forte
   brilho_alpha = clamp(1 - (_dist / _meio), 0, 1);
   //se brilho_x for mair que tamanho da sprite 
  if (brilho_x > sprite_width)
{
    brilho_x = -45; // reinicia fora da sprite
}
}

//usa no draw para desenhar o brilho
function desenhando_brilho (_esp_faixa = 5,_cor = c_white, _angel = image_angle)
{
    //desenha sprite
    draw_self();
    
    //muda o modo da gpu
    gpu_set_blendmode(bm_add);
    
   draw_sprite_general(
    sprite_index,
    image_index,

    brilho_x, 0,                    // parte da sprite (left, top)
    _esp_faixa, sprite_height,      // largura e altura da parte

    x - sprite_width/3 + brilho_x - 1,  // posição X
    y - sprite_height/2 - 2,             // posição Y

    1, 1,                           // escala X e Y
    _angel,                    // 🔥 aqui entra o ângulo
    _cor, _cor, _cor, _cor,         // cores dos 4 cantos
    brilho_alpha                    // alpha
);
    //resetando gpu
    gpu_set_blendmode(bm_normal);
}
