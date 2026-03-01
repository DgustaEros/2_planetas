if (global.em_dialogo) exit;
//qm diria que um dia eu isa usa seno e coseno
var _sinwave = 2 *sin((4 * ( +1)) * current_time / 1000)

y = lerp(y, obj_sprite_player.y + _sinwave+ 1, 0.9);
image_yscale = obj_sprite_player.image_yscale
x = obj_sprite_player.x + 6

var _dir = point_direction(x, y, mouse_x, mouse_y);
image_angle = _dir

var _intervalo = _dir == clamp(_dir, 90, 270);
if(_intervalo && obj_sprite_player.image_yscale > 0)
{
     x = lerp(x, obj_sprite_player.x - 6, 0.8);
    image_yscale = -1
}
if(_intervalo && obj_sprite_player.image_yscale < 0)
{
	image_yscale = 1
    x = lerp(x, obj_sprite_player.x - 6, 0.8);
}
   

if (mouse_check_button_pressed(mb_left) && global.bala > 0)
{
    var dist_ponta = (sprite_width / 2) - 5;

    var _xx = x + lengthdir_x(dist_ponta, _dir);
    var _yy = y + lengthdir_y(dist_ponta, _dir);

    var _bala = instance_create_layer(_xx, _yy, layer, obj_bala);

    _bala.direction = _dir;
    _bala.image_angle = _dir;
    _bala.speed = 5;
    global.bala--;
    var s = audio_play_sound(snd_arma, false, 0);

if (s != -1)
{
    audio_sound_pitch(s, random_range(0.6, 1.1));
    audio_sound_gain(s, 1, 0);
}
}