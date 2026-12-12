// Aurore Shaders - shared uniforms and colors (all colors are linear)

uniform vec3 sunPosition;
uniform vec3 upPosition;
uniform vec3 shadowLightPosition;
uniform vec3 cameraPosition;
uniform vec3 fogColor;
uniform float rainStrength;
uniform float frameTimeCounter;
uniform float far;
uniform float viewWidth;
uniform float viewHeight;
uniform int isEyeInWater;
uniform int renderStage;
uniform bool hasSkylight;
uniform ivec2 eyeBrightnessSmooth;
uniform mat4 gbufferModelView;
uniform mat4 gbufferModelViewInverse;
uniform mat4 gbufferProjection;
uniform mat4 gbufferProjectionInverse;
uniform mat4 shadowModelView;
uniform mat4 shadowProjection;

vec3 toLinear(vec3 c) { return pow(c, vec3(2.2)); }

// height of the sun: 1 = noon, 0 = horizon, -1 = midnight
float sunHeight() { return dot(normalize(sunPosition), normalize(upPosition)); }
float dayAmount() { return smoothstep(-0.06, 0.22, sunHeight()); }
float sunsetAmount() { float h = sunHeight(); return (1.0 - smoothstep(0.0, 0.32, abs(h - 0.04))); }
float nightAmount() { return 1.0 - smoothstep(-0.14, 0.02, sunHeight()); }

// light of the sun (day) or the moon (night), already reduced by rain
vec3 sunLightColor() {
    vec3 day = vec3(1.00, 0.91, 0.78) * 2.0;
    vec3 sunset = vec3(1.00, 0.46, 0.16) * 1.8;
    vec3 night = vec3(0.32, 0.42, 0.75) * 0.42;
    vec3 c = mix(day, sunset, sunsetAmount() * (1.0 - nightAmount()));
    c = mix(c, night, nightAmount());
    // the light fades when the sun or moon touches the horizon
    float edge = smoothstep(0.0, 0.08, abs(sunHeight()));
    return c * edge * (1.0 - 0.8 * rainStrength) * SUN_STRENGTH;
}

// light coming from the whole sky (shaded parts)
vec3 ambientColor() {
    vec3 day = vec3(0.45, 0.58, 0.85) * 0.95;
    vec3 sunset = vec3(0.55, 0.40, 0.50) * 0.55;
    vec3 night = vec3(0.07, 0.09, 0.17) * 0.75;
    vec3 c = mix(day, sunset, sunsetAmount() * (1.0 - nightAmount()));
    c = mix(c, night, nightAmount());
    vec3 rain = vec3(dot(c, vec3(0.33))) * 0.8;
    return mix(c, rain, rainStrength * 0.7);
}

// color of the sky in a view-space direction
vec3 skyGradient(vec3 dir) {
    vec3 up = normalize(upPosition);
    vec3 sunDir = normalize(sunPosition);
    float h = dot(dir, up);
    float horizon = pow(1.0 - clamp(h, 0.0, 1.0), 4.0);
    float day = dayAmount(), sunset = sunsetAmount() * (1.0 - nightAmount()), night = nightAmount();

    vec3 zenith = mix(vec3(0.035, 0.12, 0.46), vec3(0.003, 0.005, 0.016), night);
    vec3 horiz = mix(vec3(0.36, 0.54, 0.86), vec3(0.015, 0.020, 0.045), night);
    vec3 col = mix(zenith, horiz, horizon);

    // warm band around the sun at sunrise and sunset
    float toSun = max(dot(dir, sunDir), 0.0);
    vec3 sunsetCol = mix(vec3(0.55, 0.22, 0.30), vec3(1.00, 0.36, 0.08), pow(toSun, 1.5));
    float band = pow(1.0 - clamp(h, 0.0, 1.0), 2.0);
    col = mix(col, sunsetCol, sunset * band * (0.55 + 0.45 * toSun));
    // glow around the sun
    col += mix(vec3(1.0, 0.78, 0.50), vec3(1.0, 0.45, 0.12), sunset) * pow(toSun, 10.0) * (0.30 + 1.2 * sunset) * (1.0 - night);
    // below the horizon the sky gets darker
    col *= mix(1.0, 0.45, smoothstep(0.0, -0.4, h));

    vec3 grey = vec3(dot(col, vec3(0.30, 0.55, 0.15))) * 0.75;
    return mix(col, grey, rainStrength * 0.8);
}
