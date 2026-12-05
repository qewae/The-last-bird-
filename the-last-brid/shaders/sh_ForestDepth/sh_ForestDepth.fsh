varying vec2 v_vTexcoord;
varying vec4 v_vColour;
uniform sampler2D u_data;
uniform sampler2D u_depth_data;
uniform vec4 u_depth_uv;
uniform float u_piece;
uniform vec4 u_bird;
uniform float u_wind;
varying vec2 v_world;
uniform vec4 u_base_uv;
uniform vec4 u_data_uv;
uniform float u_data_height;
uniform float u_clock;
uniform float u_distant;

uniform float u_phase;
uniform float u_stage;
uniform vec3 u_light0;
uniform vec3 u_light1;
uniform vec3 u_light2;
uniform vec3 u_light3;
uniform vec3 u_light4;
uniform vec3 u_light5;
uniform vec3 u_light6;
uniform vec3 u_light7;
uniform vec3 u_light8;
uniform vec3 u_light9;

vec3 phase_light(vec3 c)
{
    if (u_phase < 0.5) return c;
    vec3 v = u_light0 + u_light1*c.r + u_light2*c.g + u_light3*c.b
        + u_light4*c.r*c.r + u_light5*c.g*c.g + u_light6*c.b*c.b
        + u_light7*c.r*c.g + u_light8*c.r*c.b + u_light9*c.g*c.b;
    return floor(clamp(v,0.0,1.0)*255.0+0.5)/255.0;
}

vec3 data_at(vec2 pixel)
{
    vec2 uv = (pixel + 0.5) / vec2(1536.0, u_data_height);
    return texture2D(u_data, mix(u_data_uv.xy, u_data_uv.zw, uv)).rgb;
}

float leaf_pose(float band)
{
    float delay = mod(band * 17.0 + (1.0 - u_distant) * 7.0, 11.0) * 0.014
                + u_distant * 0.18;
    float position = (band + 0.5) / 100.0;
    bool first = u_clock < 15.0;
    float elapsed = u_clock - (first ? 2.0 : 16.0)
                  - position * (first ? 4.0 : 5.5) - delay;
    if (elapsed < 0.0 || elapsed >= 2.4) return 0.0;
    float pose = floor(elapsed * 5.0);
    float exposure = 0.78 + 0.11 * (1.0 + sin(band * 0.31));
    float response = exposure * (first ? 0.7 : 1.0) * mix(1.0, 0.67, u_distant);
    if (response >= 0.75) return pose;
    if (pose == 2.0) return 1.0;
    if (pose == 3.0 || pose == 4.0) return 2.0;
    if (pose == 5.0) return 6.0;
    if (pose == 6.0) return 7.0;
    if (pose == 9.0) return 10.0;
    return pose == 11.0 ? 0.0 : pose;
}

void main()
{
    vec4 base = texture2D(gm_BaseTexture, v_vTexcoord);
    vec2 pixel = floor((v_vTexcoord - u_base_uv.xy)
                      / (u_base_uv.zw - u_base_uv.xy) * vec2(1002.0, 1500.0));
    if (u_wind > 0.5 && pixel.y < 1050.0)
    {
        vec3 bytes = floor(data_at(pixel) * 255.0 + 0.5);
        float index = dot(bytes, vec3(1.0, 256.0, 65536.0));
        vec2 map_uv = (pixel + 0.5) / vec2(1536.0, u_data_height);
        float last_stage = floor(texture2D(u_data, mix(u_data_uv.xy, u_data_uv.zw, map_uv)).a * 4.0 + 0.01);
        if (index > 0.0 && (u_distant > 0.5 || u_stage <= last_stage))
        {
            vec2 cell = vec2(mod(index, 1536.0), 1050.0 + floor(index / 1536.0) * 11.0);
            float band = floor(data_at(cell).r * 255.0 + 0.5);
            float pose = leaf_pose(band);
            if (pose > 0.0 && pose < 11.0)
                base.rgb = phase_light(data_at(cell + vec2(0.0, pose)));
        }
    }
    vec2 duv = (pixel + 0.5) / vec2(1002.0, 1500.0);
    vec4 split = texture2D(u_depth_data, mix(u_depth_uv.xy, u_depth_uv.zw, duv));
    float code = floor(split.a * 255.0 + 0.5);
    float piece = mod(code, 16.0);
    float last_stage = floor(mod(code,128.0) / 16.0);
    bool extracted = piece > 0.5 && u_stage <= last_stage && base.a >= 0.5;
    float distance_to_bird = length((v_world-u_bird.xy)/u_bird.zw);
    float fade = mix(0.18,1.0,smoothstep(0.45,1.25,distance_to_bird));
    if (u_piece < 0.5)
    {
        if (extracted)
            base = vec4(phase_light(split.rgb), code >= 128.0 ? base.a*(1.0-fade) : 0.0);
    }
    else
    {
        if (!extracted || abs(piece-u_piece) > 0.1) discard;
        base.a *= fade;
    }
    gl_FragColor = v_vColour * base;

}
