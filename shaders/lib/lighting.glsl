// Aurore Shaders - lighting of one surface (linear HDR)

uniform int heldBlockLightValue;
uniform int heldBlockLightValue2;
uniform int heldItemId;
uniform int heldItemId2;

// lightmap from vanilla: x = torches/lamps, y = sky
vec2 normLightmap(vec2 lm) { return clamp((lm - 0.03125) * 1.0667, 0.0, 1.0); }

float flicker() {
#ifdef LIGHT_FLICKER
    float t = frameTimeCounter;
    return 1.0 + 0.045 * sin(t * 10.7) + 0.03 * sin(t * 17.3 + 1.3) + 0.02 * sin(t * 4.1);
#else
    return 1.0;
#endif
}

// color of the light given by an item held in the hand
vec3 heldLightColor(int id) {
    if (id == 20002) return vec3(0.30, 0.78, 1.00);   // soul torch, soul lantern
    if (id == 20003) return vec3(1.00, 0.16, 0.05);   // redstone torch
    if (id == 20004) return vec3(0.80, 0.92, 1.00);   // sea lantern, end rod
    if (id == 20005) return vec3(1.00, 0.82, 0.48);   // glowstone, froglights
    return vec3(1.00, 0.55, 0.24);                    // torch, lantern, lava, campfire...
}

// light around the player from a torch (or other light) held in a hand
vec3 handLight(vec3 viewPos, vec3 normal) {
#ifdef HAND_LIGHT
    int level = max(heldBlockLightValue, heldBlockLightValue2);
    if (level <= 0) return vec3(0.0);
    int id = heldBlockLightValue >= heldBlockLightValue2 ? heldItemId : heldItemId2;
    float dist = length(viewPos);
    float radius = float(level) * 0.95;
    float a = clamp(1.0 - dist / radius, 0.0, 1.0);
    a = a * a * (3.0 - 2.0 * a);
    float facing = max(dot(normal, -viewPos / max(dist, 0.001)), 0.0) * 0.6 + 0.4;
    return heldLightColor(id) * a * facing * 2.2 * HAND_LIGHT_STRENGTH * flicker();
#else
    return vec3(0.0);
#endif
}

vec3 computeLight(vec2 lm, vec3 normal, float NdotL, float shadow, vec3 viewPos) {
    vec3 up = normalize(upPosition);
    // warm light from torches, lava, fire: strong close to the source, soft further away
    vec3 block = vec3(1.00, 0.56, 0.25) * (pow(lm.x, 2.4) * 1.6 + pow(lm.x, 7.0) * 1.1) * flicker();
    vec3 held = handLight(viewPos, normal);
    if (!hasSkylight) {
        // Nether and End: no sun, a dim colored ambient light
        return toLinear(fogColor) * 0.55 + vec3(0.06) + block + held;
    }
    float sky = lm.y * lm.y;
    float upFacing = dot(normal, up) * 0.5 + 0.5;
    vec3 ambient = ambientColor() * sky * mix(0.65, 1.0, upFacing);
    vec3 direct = sunLightColor() * max(NdotL, 0.0) * shadow * smoothstep(0.05, 0.5, lm.y);
    return ambient + direct + block + held + vec3(0.012, 0.012, 0.016);
}

// glowing parts of light blocks (torch flame, lava, glowstone...): returns extra light to add
vec3 blockGlow(int id, vec3 albedoLinear, vec3 albedoSrgb) {
#ifdef GLOWING_BLOCKS
    if (id < 10010 || id > 10013) return vec3(0.0);
    if (id == 10013) return albedoLinear * 2.6 * flicker();          // lava glows everywhere
    float bright = max(albedoSrgb.r, max(albedoSrgb.g, albedoSrgb.b));
    float mask = smoothstep(0.55, 0.92, bright);                      // only the bright pixels (flames, lamp)
    if (id == 10011) mask = smoothstep(0.45, 0.8, albedoSrgb.r - albedoSrgb.g * 0.5); // redstone: the red tip
    return albedoLinear * mask * 4.0 * flicker();
#else
    return vec3(0.0);
#endif
}
