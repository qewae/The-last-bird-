varying vec2 v_vTexcoord;
varying vec4 v_vColour;
uniform sampler2D u_data;
uniform sampler2D u_control;
uniform vec4 u_control_uv;
uniform float u_section_x;
uniform float u_ambient_time;
vec4 control_at(vec2 pixel)
{
    return texture2D(u_control,mix(u_control_uv.xy,u_control_uv.zw,
        clamp((pixel+0.5)/vec2(1002.0,1500.0),vec2(0.0),vec2(1.0))));
}
uniform vec4 u_base_uv;
uniform vec4 u_data_uv;
uniform float u_data_height;
uniform float u_clock;
uniform float u_distant;

uniform float u_base_day;
uniform float u_wind;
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
    vec2 pixel = floor((v_vTexcoord-u_base_uv.xy)/(u_base_uv.zw-u_base_uv.xy)*vec2(1002.0,1500.0));
    vec4 control=control_at(pixel);
    float t=u_ambient_time;
    float angle=t*1.8+pixel.y*.012+(pixel.x+u_section_x)*.003;
    vec2 leaf=vec2(sin(angle)*4.0+sin(angle*.63)*1.5,sin(angle*.72)*1.3)*control.g;
    vec2 water=vec2(0.0); // Pond now uses native frame sprites.
    // Native sections have one guard texel. Bring displacement to zero inside
    // eight pixels of each join, avoiding sampling another atlas element.
    float seam=smoothstep(1.0,9.0,min(pixel.x,1001.0-pixel.x));
    vec2 shifted=clamp(pixel+floor((leaf+water)*seam+0.5),vec2(0.0),vec2(1001.0,1499.0));
    vec2 sample_uv=mix(u_base_uv.xy,u_base_uv.zw,(shifted+0.5)/vec2(1002.0,1500.0));
    vec4 base=texture2D(gm_BaseTexture,sample_uv);
    base.a*=step(.5,control.b)*step(.5,control_at(shifted).b);
    pixel=shifted;
    if (u_base_day > 0.5) base.rgb = phase_light(base.rgb);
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
    gl_FragColor = v_vColour * base;
}
