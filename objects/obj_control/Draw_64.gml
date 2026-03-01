//aplicando o shader do capiroto
shader_set(sh_planeta);

var u = shader_get_uniform(sh_planeta, "u_curva");
shader_set_uniform_f(u, curva_visual);

var sx = 0;
var sy = 0;
//adaptando o screenshake 
if (instance_exists(obj_screenshake))
{
    sx = obj_screenshake.shake_x;
    sy = obj_screenshake.shake_y;
}

draw_surface(application_surface, sx, sy);

shader_reset();