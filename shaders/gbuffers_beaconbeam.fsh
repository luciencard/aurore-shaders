#version 330 compatibility
#define FRAGMENT
#define EMISSIVE
#include "/lib/settings.glsl"
#include "/lib/common.glsl"
#include "/lib/shadows.glsl"
#include "/lib/lighting.glsl"

uniform sampler2D gtexture;
uniform vec4 entityColor;
in vec2 texcoord;
in vec2 lmcoord;
in vec4 glcolor;
in vec3 normalView;
in vec3 shadowClip;
in vec3 viewPos;
flat in int blockId;

/* RENDERTARGETS: 0 */
layout(location = 0) out vec4 outColor;

void main() {
    vec4 albedo = texture(gtexture, texcoord) * glcolor;
    if (albedo.a < 0.1) discard;
#ifdef ENTITIES
    albedo.rgb = mix(albedo.rgb, entityColor.rgb, entityColor.a);
#endif
    vec3 albedoSrgb = albedo.rgb;
    albedo.rgb = toLinear(albedo.rgb);
    vec2 lm = normLightmap(lmcoord);
    vec3 n = normalize(normalView);
    float NdotL = dot(n, normalize(shadowLightPosition));
    // leaves and plants let light through: light them from both sides
    if (blockId >= 10001 && blockId <= 10003) NdotL = abs(NdotL) * 0.7 + 0.3;
    float shadow = NdotL > 0.0 ? getShadow(shadowClip, length(viewPos)) : 0.0;
#ifdef EMISSIVE
    vec3 light = vec3(1.6);
#else
    vec3 light = computeLight(lm, n, NdotL, shadow, viewPos);
#endif
    vec3 col = albedo.rgb * light;
#ifdef HAND
    // a light item held in the hand glows (torch flame, lantern...)
    int glowId = heldItemId >= 20001 ? 10010 : 0;
    if (heldItemId == 20003) glowId = 10011;
    col += blockGlow(glowId, albedo.rgb, albedoSrgb);
#else
    col += blockGlow(blockId, albedo.rgb, albedoSrgb);
#endif
    outColor = vec4(col, albedo.a);
}
