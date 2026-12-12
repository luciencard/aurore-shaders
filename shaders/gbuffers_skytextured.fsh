#version 330 compatibility
#include "/lib/settings.glsl"
#include "/lib/common.glsl"
uniform sampler2D gtexture;
in vec2 texcoord; in vec4 glcolor;
/* RENDERTARGETS: 0 */
layout(location = 0) out vec4 outColor;
void main() {
    vec4 c = texture(gtexture, texcoord) * glcolor;
    float boost = renderStage == MC_RENDER_STAGE_SUN ? 2.5 : 1.4;
    outColor = vec4(toLinear(c.rgb) * boost * (1.0 - rainStrength), c.a);
}
