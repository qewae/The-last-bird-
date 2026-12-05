varying vec2 v_vTexcoord;
varying vec4 v_vColour;
uniform sampler2D u_control;
uniform vec4 u_control_uv;
uniform vec4 u_base_uv;
uniform vec4 u_pixel_bounds;
uniform vec2 u_size;
uniform float u_ambient_time;
uniform float u_world_x;
void main()
{
    vec2 fraction=(v_vTexcoord-u_base_uv.xy)/(u_base_uv.zw-u_base_uv.xy);
    vec2 pixel=u_pixel_bounds.xy+fraction*u_pixel_bounds.zw;
    vec2 control_uv=mix(u_control_uv.xy,u_control_uv.zw,pixel/u_size);
    float weight=texture2D(u_control,control_uv).g;
    float t=u_ambient_time;
    float angle=t*1.8+pixel.y*.012+u_world_x*.003;
    vec2 shift=floor(vec2(sin(angle)*5.0+sin(angle*.63)*2.0,
        sin(angle*.72)*1.5)*weight+0.5);
    vec2 source=clamp(pixel+shift,u_pixel_bounds.xy+vec2(.5),u_pixel_bounds.xy+u_pixel_bounds.zw-vec2(.5));
    vec2 uv=mix(u_base_uv.xy,u_base_uv.zw,(source-u_pixel_bounds.xy)/u_pixel_bounds.zw);
    gl_FragColor=v_vColour*texture2D(gm_BaseTexture,uv);
}
