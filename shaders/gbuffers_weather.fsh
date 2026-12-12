#version 330 compatibility
#include "/lib/settings.glsl"
#include "/lib/common.glsl"
uniform sampler2D gtexture;
in vec2 texcoord; in vec2 lmcoord; in vec4 glcolor;
/* RENDERTARGETS: 0 */
layout(location = 0) out vec4 outColor;
void main() {
    vec4 albedo = texture(gtexture, texcoord) * glcolor;
    if (albedo.a < 0.05) discard;
    float grey = dot(albedo.rgb, vec3(0.33));
    vec3 c = mix(vec3(grey), albedo.rgb, 0.25); // rain drops are almost colorless
    outColor = vec4(toLinear(c) * (ambientColor() * 1.6 + 0.05), albedo.a * 0.3);
}
