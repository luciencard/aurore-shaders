#version 330 compatibility
#define FRAGMENT
#include "/lib/settings.glsl"
#include "/lib/common.glsl"
#include "/lib/lighting.glsl"
uniform sampler2D gtexture;
in vec2 texcoord; in vec2 lmcoord; in vec4 glcolor;
/* RENDERTARGETS: 0 */
layout(location = 0) out vec4 outColor;
void main() {
    vec4 albedo = texture(gtexture, texcoord) * glcolor;
    if (albedo.a < 0.1) discard;
    vec2 lm = normLightmap(lmcoord);
    vec3 light = computeLight(lm, normalize(upPosition), 0.6, 1.0, vec3(0.0, 0.0, -4.0));
    outColor = vec4(toLinear(albedo.rgb) * light, albedo.a);
}
