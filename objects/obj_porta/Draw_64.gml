//transiçao maneiraça pq eu to sem tempo de fazer uma melhor
if (transicao)
{
    draw_set_color(c_black);
    draw_set_alpha(alpha_trans);
    draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
    draw_set_alpha(1);
}