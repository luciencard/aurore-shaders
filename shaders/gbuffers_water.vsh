#version 330 compatibility
#define VERTEX
#include "/lib/settings.glsl"
#include "/lib/common.glsl"
#include "/lib/shadows.glsl"

in vec4 mc_Entity;
in vec4 mc_midTexCoord;
out vec2 texcoord;
out vec2 lmcoord;
out vec4 glcolor;
out vec3 normalView;
out vec3 shadowClip;
out vec3 viewPos;
flat out int blockId;
out vec3 worldPos;

void main() {
    texcoord = (gl_TextureMatrix[0] * gl_MultiTexCoord0).xy;
    lmcoord = (gl_TextureMatrix[1] * gl_MultiTexCoord1).xy;
    glcolor = gl_Color;
    normalView = normalize(gl_NormalMatrix * gl_Normal);
    blockId = int(mc_Entity.x + 0.5);
    vec4 vpos = gl_ModelViewMatrix * gl_Vertex;
    vec3 playerPos = (gbufferModelViewInverse * vpos).xyz;
#ifdef WAVING_PLANTS
#ifdef TERRAIN
    if (blockId == 10001 || blockId == 10002 || blockId == 10003) {
        vec3 w = playerPos + cameraPosition;
        float t = frameTimeCounter;
        float s = sin(t * 1.7 + w.x * 0.63 + w.z * 0.41) * 0.06 + sin(t * 2.9 + w.z * 0.93 - w.x * 0.2) * 0.025;
        float amount = (blockId == 10001) ? float(gl_MultiTexCoord0.t < mc_midTexCoord.t) : (blockId == 10003 ? 1.0 : 0.35);
        playerPos.xz += vec2(s, s * 0.6) * amount * (1.0 + rainStrength) * smoothstep(0.2, 0.6, lmcoord.y);
        vpos = gbufferModelView * vec4(playerPos, 1.0);
    }
#endif
#endif
    viewPos = vpos.xyz;
    worldPos = playerPos + cameraPosition;
    // move the point a little along its normal so surfaces don't shadow themselves
    vec3 normalPlayer = mat3(gbufferModelViewInverse) * normalView;
    vec3 biased = playerPos + normalPlayer * (0.03 + length(playerPos) * 0.0025);
    shadowClip = (shadowProjection * (shadowModelView * vec4(biased, 1.0))).xyz;
    gl_Position = gl_ProjectionMatrix * vpos;
}
