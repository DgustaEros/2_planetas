//coloca essa funcao no create do obj
function inicia_efeito_squash()
{
    //iniciando as variáveis que eu vou usar
    xscale = 1;
    yscale = 1;
}

//ele vai definir qual valor vai ter o meu "amassar"
//aqui vc coloca aonde e quando vc qr usa o efeito
function efeito_squash(_xscale = 1, _yscale = 1)
{
    xscale = _xscale
    yscale = _yscale
}
//isso aqui vc coloca no step
function retorna_squash(_qtd = 0.1)
{
    xscale = lerp(xscale, 1, _qtd)
    yscale = lerp(yscale, 1, _qtd)
}

//isso aqui coloca no draw
function desenha_efeito_squash()
{
    draw_sprite_ext(sprite_index, image_index, x, y, xscale * sign(image_xscale), yscale, image_angle, image_blend, image_alpha);
    //draw_sprite_ext(sprite_index, image_index, x, y, xscale, yscale, image_angle, image_blend, image_alpha); 


}
