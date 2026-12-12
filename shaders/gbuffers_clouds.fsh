#version 330 compatibility
#include "/lib/settings.glsl"
#include "/lib/common.glsl"
uniform sampler2D gtexture;
in vec2 texcoord; in vec4 glcolor; in vec3 viewPos;
/* RENDERTARGETS: 0 */
layout(location = 0) out vec4 outColor;
void main() {
    vec4 c = texture(gtexture, texcoord) * glcolor;
    if (c.a < 0.05) discard;
    vec3 light = ambientColor() * 1.3 + sunLightColor() * 0.55;
    vec3 col = toLinear(vec3(0.95, 0.96, 1.0)) * light;
    // far clouds fade into the sky
    float fade = smoothstep(far * 1.5, far * 4.0, length(viewPos));
    col = mix(col, skyGradient(normalize(viewPos)), fade);
    outColor = vec4(col, c.a * 0.85 * (1.0 - fade * 0.6));
}
