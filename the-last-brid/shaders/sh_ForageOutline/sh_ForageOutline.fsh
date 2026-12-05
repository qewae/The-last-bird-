varying vec2 v_vTexcoord;
varying vec4 v_vColour;
uniform float u_opacity;
void main() {
    float a = texture2D(gm_BaseTexture, v_vTexcoord).a;
    gl_FragColor = vec4(1.0, 0.98, 0.89, a * v_vColour.a * u_opacity);
}
