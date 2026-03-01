varying vec2 v_vTexcoord;

uniform float u_curva;

void main()
{
    vec2 uv = v_vTexcoord;

    float dx = uv.x - 0.5;

    uv.y -= dx * dx * u_curva;

    uv = clamp(uv, 0.0, 1.0);

    gl_FragColor = texture2D(gm_BaseTexture, uv);
}