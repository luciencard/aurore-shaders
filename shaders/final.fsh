#version 330 compatibility
#include "/lib/settings.glsl"
/*
const int colortex0Format = RGBA16F;
const int colortex1Format = RGBA8;
const vec4 colortex1ClearColor = vec4(0.0, 0.0, 0.0, 0.0);
*/
uniform sampler2D colortex0;
in vec2 texcoord;
layout(location = 0) out vec4 outColor;

vec3 acesFilm(vec3 x) {
    return clamp((x * (2.51 * x + 0.03)) / (x * (2.43 * x + 0.59) + 0.14), 0.0, 1.0);
}

void main() {
    vec3 col = texture(colortex0, texcoord).rgb * EXPOSURE;
    col = acesFilm(col);
    col = pow(col, vec3(1.0 / 2.2));
    float grey = dot(col, vec3(0.2126, 0.7152, 0.0722));
    col = mix(vec3(grey), col, SATURATION);
    col = mix(col, col * col * (3.0 - 2.0 * col), 0.25); // a little contrast
#ifdef VIGNETTE
    vec2 d = texcoord - 0.5;
    col *= 1.0 - dot(d, d) * 0.55;
#endif
    outColor = vec4(col, 1.0);
}
