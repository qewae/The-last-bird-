varying vec2 v_vTexcoord;
varying vec4 v_vColour;
uniform sampler2D u_mask;
uniform vec4 u_base;
uniform vec4 u_mask_rect;
uniform float u_world_x;
uniform float u_clock;
uniform float u_strength;

void main()
{
    vec2 size = vec2(1016.0, 1500.0);
    vec2 uv = (v_vTexcoord - u_base.xy) / (u_base.zw - u_base.xy);
    float mask = texture2D(u_mask, mix(u_mask_rect.xy, u_mask_rect.zw, uv)).r;
    float tick = floor(u_clock * 5.0) * 0.2;
    float world_x = u_world_x + uv.x * size.x - 8.0;
    float start = u_clock < 15.0 ? 2.0 : 16.0;
    float travel = (u_clock < 15.0 ? 4.0 : 5.5) * world_x / 15000.0;
    float age = tick - start - travel;
    float pulse = smoothstep(0.0, 0.5, age) * (1.0 - smoothstep(1.8, 2.4, age));
    float dx = floor(2.7 * u_strength * mask * pulse * sin(age * 8.5 + uv.y * 52.0) + 0.5);
    vec2 shifted = clamp(uv + vec2(dx, 0.0) / size, 0.5 / size, 1.0 - 0.5 / size);
    gl_FragColor = v_vColour * texture2D(gm_BaseTexture, mix(u_base.xy, u_base.zw, shifted));
}
