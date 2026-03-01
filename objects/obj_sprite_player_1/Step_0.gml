x = obj_player.x
y = obj_player.y - 11

 if (keyboard_check_pressed(vk_space)) 
{
    invert_ima = !invert_ima;
}

var target = invert_ima ? -1 : 1;

image_yscale = lerp(image_yscale, target, 0.3);

if (abs(image_yscale - target) < 0.01)
{
    image_yscale = target;
}
if(keyboard_check(ord("A")))
{
    image_xscale = -1
}
if(keyboard_check(ord("D")))
{
    image_xscale = 1
}