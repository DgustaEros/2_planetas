var _sinwave = 5 *sin((5 * ( +1)) * current_time / 1000);
//var _coswave = 5 *cos((7 * ( +1)) * current_time / 1000);
y = lerp(y ,_sinwave + y, 0.1);
//x = lerp(x, _coswave + x, 0.1);
image_angle ++;