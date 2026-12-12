#version 330 compatibility
#include "/lib/settings.glsl"
#include "/lib/common.glsl"
#include "/lib/shadows.glsl"
in vec4 mc_Entity;
in vec4 mc_midTexCoord;
out vec2 texcoord; out vec4 glcolor; flat out int blockId;
void main() {
    texcoord = (gl_TextureMatrix[0] * gl_MultiTexCoord0).xy;
    glcolor = gl_Color;
    blockId = int(mc_Entity.x + 0.5);
    vec4 pos = ftransform();
    gl_Position = vec4(distortShadow(pos.xyz), pos.w);
}
