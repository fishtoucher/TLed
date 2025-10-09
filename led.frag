#version 450

layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    vec2 u_resolution;
    int samples;
};
layout(binding = 1) uniform sampler2D u_src;

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;



void main() {

    vec2 uv = qt_TexCoord0;

    vec2 texelSize = 1.0 / u_resolution;
    float radius = samples / 2.0;
    vec4 sum = vec4(0.0);
    int count = 0;

    for (int x = -samples; x <= samples; x++) {
        for (int y = -samples; y <= samples; y++) {
            float fx = x;
            float fy = y;
            float weight = exp(-(fx * fx + fy * fy) / (2.0 * radius * radius));

            vec2 sampleCoord = uv + vec2(fx, fy) * texelSize;

            sum += texture(u_src, sampleCoord) * weight * 1.5;
            count++;
        }
    }

    fragColor = (sum / float(count)) * qt_Opacity;
    // fragColor = texture(u_src, uv);
}
