// Aurore Shaders - settings (changed from the shader options screen)

#define SHADOW_QUALITY 1 // [0 1 2]
#define WAVING_PLANTS
#define WATER_WAVES
#define FOG_DENSITY 1.0 // [0.5 0.75 1.0 1.25 1.5 2.0]
#define EXPOSURE 1.0 // [0.7 0.8 0.9 1.0 1.1 1.2 1.3 1.5]
#define SATURATION 1.05 // [0.80 0.90 1.00 1.05 1.10 1.20 1.30]
#define SUN_STRENGTH 1.0 // [0.6 0.8 1.0 1.2 1.4]
#define VIGNETTE
#define HAND_LIGHT
#define HAND_LIGHT_STRENGTH 1.0 // [0.5 0.75 1.0 1.25 1.5]
#define LIGHT_FLICKER
#define GLOWING_BLOCKS

const int shadowMapResolution = 1536; // [1024 1536 2048]
const float shadowDistance = 96.0; // [64.0 96.0 128.0]
const float shadowDistanceRenderMul = 1.0;
const float sunPathRotation = -25.0; // [-40.0 -25.0 -10.0 0.0]
const bool shadowHardwareFiltering = true;
