#version 450

layout(std140, binding = 0) uniform buf {
    mat4 qt_Matrix;
    float qt_Opacity;
    vec2 u_resolution;
    float radius;
    int samples;
};
layout(binding = 1) uniform sampler2D u_src;

layout(location = 0) in vec2 qt_TexCoord0;
layout(location = 0) out vec4 fragColor;



void main() {

    vec2 uv = qt_TexCoord0;
    // uv = uv / 2.0 + 0.25;

    vec2 texelSize = 1.0 / u_resolution;
    vec4 sum = vec4(0.0);
    int count = 0;

    // for (int x = -radius; x <= radius; x++) {
    //     for (int y = -radius; y <= radius; y++) {
    //         vec2 offset = vec2(float(x), float(y)) * texelSize;
    //         vec2 sampleCoord = uv + offset;

    //         sum += texture(u_src, sampleCoord);
    //         count++;
    //     }
    // }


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


    float r = (sum / float(count)).r;
    float a = (sum / float(count)).a;

    fragColor = vec4(r, 0.0, 0.0, a) * qt_Opacity;
    // fragColor = texture(u_src, uv) * qt_Opacity;
    // fragColor = vec4((sum / float(count)).r * (sum / float(count)).a, 0.0, 0.0, 1.0)  * qt_Opacity;
    // fragColor = (sum / float(count)) * qt_Opacity;
    // fragColor = (sum / float(count)).r > 0.0 ? vec4(0.0, 0.0, 1.0, 1.0) : vec4(0.0, 1.0, 0.0, 1.0) * qt_Opacity;
    // fragColor = texture(u_src, uv).r > 0.0 ? vec4(0.0, 0.0, 1.0, 1.0) : vec4(0.0, 1.0, 0.0, 1.0) * qt_Opacity;
}
