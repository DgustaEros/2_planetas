var _layer = layer_tilemap_get_id("tl_chao");
if(place_meeting(x, y, _layer)) instance_destroy()
image_xscale = lerp(image_xscale, 1.2, 0.3)
image_yscale = lerp(image_yscale, 1.2, 0.3)
speed += 0.3
