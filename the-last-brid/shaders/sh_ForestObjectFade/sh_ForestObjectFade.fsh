varying vec2 v_vTexcoord;
varying vec4 v_vColour;
varying vec2 v_world;
uniform vec4 u_bird;
void main(){
    vec4 color=texture2D(gm_BaseTexture,v_vTexcoord)*v_vColour;
    float d=length((v_world-u_bird.xy)/u_bird.zw);
    color.a*=mix(0.18,1.0,smoothstep(0.45,1.25,d));
    gl_FragColor=color;
}
