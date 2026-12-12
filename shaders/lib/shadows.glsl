// Aurore Shaders - sun shadows (cheap soft shadows)
uniform sampler2DShadow shadowtex0;

vec3 distortShadow(vec3 p) {
    float f = length(p.xy) * 0.88 + 0.12;
    return vec3(p.xy / f, p.z * 0.2);
}

#ifdef FRAGMENT
float getShadow(vec3 shadowClip, float distanceToCamera) {
    vec3 p = distortShadow(shadowClip) * 0.5 + 0.5;
    if (p.x <= 0.0 || p.x >= 1.0 || p.y <= 0.0 || p.y >= 1.0 || p.z >= 1.0) return 1.0;
    p.z -= 0.0004;
    float texel = 1.0 / float(shadowMapResolution);
    float s;
    #if SHADOW_QUALITY == 0
        s = texture(shadowtex0, p);
    #elif SHADOW_QUALITY == 1
        s  = texture(shadowtex0, p + vec3(-0.5, -0.5, 0.0) * texel);
        s += texture(shadowtex0, p + vec3( 0.5, -0.5, 0.0) * texel);
        s += texture(shadowtex0, p + vec3(-0.5,  0.5, 0.0) * texel);
        s += texture(shadowtex0, p + vec3( 0.5,  0.5, 0.0) * texel);
        s *= 0.25;
    #else
        s = 0.0;
        for (int i = 0; i < 8; i++) {
            float a = float(i) * 0.785398 + 0.4;
            s += texture(shadowtex0, p + vec3(cos(a), sin(a), 0.0) * texel * 1.25);
        }
        s *= 0.125;
    #endif
    // fade out at the edge of the shadow distance instead of a hard line
    return mix(s, 1.0, smoothstep(shadowDistance * 0.8, shadowDistance, distanceToCamera));
}
#endif
