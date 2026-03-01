var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

var _tam_menu = array_length(menu_inicial);

draw_set_font(fnt_menu);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

var _wgui = display_get_gui_width();
var _hgui = display_get_gui_height();

var base_y = _hgui - menu_bottom_offset;

var _hstr = string_height("I") * menu_scale;

for (var _i = 0; _i < _tam_menu; _i++)
{
    var _wstr = string_width(menu_inicial[_i]) * esc[_i];

    var _x1 = _wgui/2 - _wstr/2;
    var _y1 = base_y + _hstr * _i - _hstr/2;
    var _x2 = _wgui/2 + _wstr/2;
    var _y2 = base_y + _hstr * _i + _hstr/2;

    var alvo = menu_scale;

    if (point_in_rectangle(_mx, _my, _x1, _y1, _x2, _y2))
    {
        alvo = menu_scale * 1.5;
        draw_set_color(c_red)
        if (mouse_check_button_pressed(mb_left))
        {
            room_goto(rm_menu_inicio);
        }
    }
    else {
    	draw_set_color(c_white)
    }
    
    // LERP CORRETO
    esc[_i] = lerp(esc[_i], alvo, 0.15);

    draw_text_transformed(
        _wgui/2,
        base_y + _hstr * _i,
        menu_inicial[_i],
        esc[_i],
        esc[_i],
        0
    );
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_font(-1);