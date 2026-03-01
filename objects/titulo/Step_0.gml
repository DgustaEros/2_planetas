alpha += fade_speed * fade_dir;

// quando fica invisível
if (alpha <= 0)
{
    alpha = 0;
    fade_dir = 1; // começa aparecer
}

// quando fica totalmente visível
if (alpha >= 1)
{
    alpha = 1;
    fade_dir = -1; // começa sumir
}