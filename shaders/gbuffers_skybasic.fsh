#version 330 compatibility
#include "/lib/settings.glsl"
#include "/lib/common.glsl"
in vec4 glcolor;
/* RENDERTARGETS: 0 */
layout(location = 0) out vec4 outColor;
void main() {
    if (renderStage == MC_RENDER_STAGE_STARS) {
        outColor = vec4(glcolor.rgb * 1.5 * nightAmount() * (1.0 - rainStrength), glcolor.a);
        return;
    }
    if (renderStage == MC_RENDER_STAGE_SUNSET) discard; // our own sky already has the sunset colors
    vec4 v = gbufferProjectionInverse * vec4(gl_FragCoord.xy / vec2(viewWidth, viewHeight) * 2.0 - 1.0, 1.0, 1.0);
    outColor = vec4(skyGradient(normalize(v.xyz)), 1.0);
}
