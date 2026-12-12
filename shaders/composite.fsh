#version 330 compatibility
#include "/lib/settings.glsl"
#include "/lib/common.glsl"
uniform sampler2D colortex0;
uniform sampler2D depthtex0;
uniform sampler2D depthtex1;
uniform sampler2D colortex1;

vec3 viewFromDepth(vec2 uv, float d) {
    vec4 v = gbufferProjectionInverse * vec4(vec3(uv, d) * 2.0 - 1.0, 1.0);
    return v.xyz / v.w;
}
in vec2 texcoord;
/* RENDERTARGETS: 0 */
layout(location = 0) out vec4 outColor;
void main() {
    vec3 col = texture(colortex0, texcoord).rgb;
    float depth = texture(depthtex0, texcoord).r;
    vec4 v = gbufferProjectionInverse * vec4(vec3(texcoord, depth) * 2.0 - 1.0, 1.0);
    v.xyz /= v.w;
    float dist = length(v.xyz);
    vec3 dir = v.xyz / dist;
    float eyeSky = eyeBrightnessSmooth.y / 240.0;

    if (isEyeInWater == 1) {
        vec3 waterFog = vec3(0.02, 0.09, 0.13) * (ambientColor() * 1.5 * eyeSky + 0.03);
        col = mix(col, waterFog, 1.0 - exp(-dist * 0.07));
    } else if (isEyeInWater == 2) {
        col = mix(col, vec3(1.0, 0.25, 0.02), 1.0 - exp(-dist * 1.2));
    } else if (depth < 1.0) {
        vec4 water = texture(colortex1, texcoord);
        if (water.r > 0.5) {
            // light is absorbed in deep water: the bottom fades into blue-green
            float waterDepth = length(viewFromDepth(texcoord, texture(depthtex1, texcoord).r) - v.xyz);
            float absorb = 1.0 - exp(-waterDepth * 0.28);
            vec3 deep = vec3(0.010, 0.045, 0.065) * (ambientColor() * 1.6 * water.b + 0.02);
            col = mix(col, deep, absorb * 0.85 * (1.0 - water.g));
        }
        float density = (0.0012 + rainStrength * 0.009) * FOG_DENSITY;
        float fog = 1.0 - exp(-dist * density);
        fog = max(fog, smoothstep(far * 0.8, far, dist)); // hides the edge of loaded chunks
        vec3 fogCol = hasSkylight ? skyGradient(dir) * mix(0.25, 1.0, eyeSky) : toLinear(fogColor) * 0.5;
        col = mix(col, fogCol, fog);
    }
    outColor = vec4(col, 1.0);
}
