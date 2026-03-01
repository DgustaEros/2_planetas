if (transicao)
{ 
    alpha_trans += 0.09;

    if (alpha_trans >= 1)
    {
        room_goto(rm_menu_inicio);
    }
}