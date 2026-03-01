//iniciando efeito pisca
//para coloca no create
function inicia_pisca ()
{
    image_xscale = 1;
    image_yscale = 1;
    dir = 1;
    
    alpha_brilho = 0;
    cor_brilho = c_white;
}

//aplicando o efeito
function usa_pisca (_cor = c_white, _brilho = 1)
{
    alpha_brilho = _brilho;
    cor_brilho = _cor;
}

//voltando a cor pra a cor normal
//se uda no step
function retorna_pisca (_vel = 0.1)
{
    alpha_brilho = lerp(alpha_brilho, 0, _vel);
}


//agora para desenhas
//vai no draw
function desenha_pisca ()
{
    //se meu alpha for meno igual a 0 retorna
    if(alpha_brilho <= 0.01) return;
    
    shader_set(sh_muda_cor);
    draw_sprite_ext(sprite_index, image_index, x, y, xscale * sign(image_xscale), yscale, image_angle, cor_brilho, alpha_brilho);
    shader_reset();
}