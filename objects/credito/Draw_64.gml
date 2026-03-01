draw_set_font(fnt_dialogo);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

var _w = display_get_gui_width();
var _h = display_get_gui_height();

draw_set_alpha(alpha);
draw_text(_w/2, _h/2, texto);

draw_set_alpha(1);