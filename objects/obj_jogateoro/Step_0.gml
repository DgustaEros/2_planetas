tempo_astro++;

if (tempo_astro >= intervalo)
{
    tempo_astro = 0;
    
    if (instance_exists(obj_player))
    {
        var _dir = point_direction(x, y, obj_player.x, obj_player.y);
        
        
        if (irandom(9) == 0)
        {
            var _astro = instance_create_layer(x, y, "Instances", obj_lua);
            _astro.direction = _dir;
            _astro.speed = 1;
        }
        else
        {
            var _astro = instance_create_layer(x, y, "Instances", obj_metroro);
            _astro.direction = _dir;
            _astro.speed = 1;
            _astro.image_angle = _dir - 225 ;
        }
    }
}