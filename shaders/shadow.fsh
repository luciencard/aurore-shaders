#version 330 compatibility
uniform sampler2D gtexture;
in vec2 texcoord; in vec4 glcolor; flat in int blockId;
layout(location = 0) out vec4 outColor;
void main() {
    if (blockId == 10008) discard; // water doesn't cast shadows
    vec4 c = texture(gtexture, texcoord) * glcolor;
    if (c.a < 0.1) discard;
    outColor = c;
}
