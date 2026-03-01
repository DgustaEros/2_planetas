//pego esse seno e coseno receba
var _sinwave = 5 *sin(7 * current_time / 1000);
var _coswave = 5 *cos(7 * current_time / 1000);
//ondinha~~~~~~
y = lerp(y ,_sinwave + y, 0.1);
x = lerp(x, _coswave + x, 0.1);
