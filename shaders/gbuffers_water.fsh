#version 330 compatibility
#define FRAGMENT
#include "/lib/settings.glsl"
#include "/lib/common.glsl"
#include "/lib/shadows.glsl"
#include "/lib/lighting.glsl"

uniform sampler2D gtexture;
in vec2 texcoord; in vec2 lmcoord; in vec4 glcolor; in vec3 normalView; in vec3 shadowClip; in vec3 viewPos; in vec3 worldPos;
flat in int blockId;
/* RENDERTARGETS: 0,1 */
layout(location = 0) out vec4 outColor;
layout(location = 1) out vec4 outWater; // r = water, g = how much it reflects

float waveHeight(vec2 p) {
    float t = frameTimeCounter;
    return sin(p.x * 0.8 + t * 1.3) * 0.40 + sin(p.y * 1.1 - t * 0.9) * 0.32
         + sin((p.x + p.y) * 2.3 + t * 2.1) * 0.12 + sin((p.x - p.y) * 3.9 - t * 2.6) * 0.06;
}

void main() {
    vec4 albedo = texture(gtexture, texcoord) * glcolor;
    vec2 lm = normLightmap(lmcoord);
    vec3 n = normalize(normalView);
    vec3 L = normalize(shadowLightPosition);
    float NdotL = dot(n, L);
    float shadow = NdotL > 0.0 ? getShadow(shadowClip, length(viewPos)) : 0.0;

    if (blockId != 10008) {
        // glass, ice, slime...: normal lighting
        if (albedo.a < 0.02) discard;
        outColor = vec4(toLinear(albedo.rgb) * computeLight(lm, n, NdotL, shadow, viewPos), albedo.a);
        outWater = vec4(0.0);
        return;
    }

    vec3 up = normalize(upPosition);
#ifdef WATER_WAVES
    if (dot(n, up) > 0.5) {
        vec2 p = worldPos.xz;
        float e = 0.08;
        float hx = waveHeight(p + vec2(e, 0.0)) - waveHeight(p - vec2(e, 0.0));
        float hz = waveHeight(p + vec2(0.0, e)) - waveHeight(p - vec2(0.0, e));
        vec3 wn = normalize(vec3(-hx * 0.35, 2.0 * e, -hz * 0.35) / (2.0 * e));
        n = normalize(mat3(gbufferModelView) * wn);
    }
#endif
    vec3 v = normalize(viewPos);
    vec3 r = reflect(v, n);
    float fresnel = 0.03 + 0.97 * pow(1.0 - clamp(dot(-v, n), 0.0, 1.0), 5.0);
    float sky = lm.y * lm.y;
    vec3 reflection = (hasSkylight ? skyGradient(r) * 0.85 : toLinear(fogColor) * 0.4) * sky;
    vec3 base = toLinear(albedo.rgb) * vec3(0.22, 0.34, 0.40) * computeLight(lm, n, max(NdotL, 0.0), shadow, viewPos);
    vec3 spec = sunLightColor() * pow(max(dot(r, L), 0.0), 160.0) * shadow * 4.0;
    vec3 col = mix(base, reflection, fresnel) + spec;
    outColor = vec4(col, clamp(mix(0.62, 1.0, fresnel) + length(spec) * 0.2, 0.0, 1.0));
    outWater = vec4(1.0, fresnel, sky, 1.0);
}
