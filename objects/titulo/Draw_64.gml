draw_set_font(fnt_twing_G);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_fuchsia);

var _w = display_get_gui_width();
var _h = display_get_gui_height();

draw_set_alpha(alpha);
draw_text(_w/2, _h/3, texto);
draw_set_alpha(1);
draw_set_color(-1);