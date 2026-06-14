#version 120

/*
Greg Band Pass for Autodesk Flame
Copyright (c) 2026 Ryan Wood
Contact: ryan@truenorthcreativetech.com
License: MIT License. See LICENSE in the project repository.

This shader is original work and is not a port of third-party shader code.
*/

uniform sampler2D input1;

uniform float adsk_result_w;
uniform float adsk_result_h;

uniform float fine_radius;
uniform float coarse_radius;
uniform float gain;
uniform float positive_gain;
uniform float negative_gain;
uniform float detail_bias;
uniform float soft_clip;
uniform float mix_amount;
uniform bool monochrome;
uniform bool affect_alpha;
uniform int output_mode;

float luminance(vec3 color)
{
    return dot(color, vec3(0.2126, 0.7152, 0.0722));
}

vec4 sample_input(vec2 uv)
{
    return texture2D(input1, clamp(uv, vec2(0.0), vec2(1.0)));
}

float signed_soft_clip(float value, float amount)
{
    float clipped = value / (1.0 + abs(value));
    return mix(value, clipped, clamp(amount, 0.0, 1.0));
}

float shape_detail(float value)
{
    float biased = value + detail_bias;
    float scaled = max(biased, 0.0) * gain * positive_gain;
    scaled += min(biased, 0.0) * gain * negative_gain;
    return signed_soft_clip(scaled, soft_clip);
}

vec3 shape_detail(vec3 value)
{
    return vec3(
        shape_detail(value.r),
        shape_detail(value.g),
        shape_detail(value.b)
    );
}

vec4 ring_blur(vec2 uv, float radius_px)
{
    if (radius_px <= 0.001) {
        return sample_input(uv);
    }

    vec2 pixel = vec2(1.0 / max(adsk_result_w, 1.0), 1.0 / max(adsk_result_h, 1.0));
    vec2 inner = pixel * (radius_px * 0.75);
    vec2 outer = pixel * (radius_px * 1.50);

    vec4 accum = sample_input(uv) * 0.20;

    accum += sample_input(uv + vec2( inner.x,  0.0)) * 0.075;
    accum += sample_input(uv + vec2(-inner.x,  0.0)) * 0.075;
    accum += sample_input(uv + vec2( 0.0,  inner.y)) * 0.075;
    accum += sample_input(uv + vec2( 0.0, -inner.y)) * 0.075;
    accum += sample_input(uv + vec2( inner.x,  inner.y)) * 0.075;
    accum += sample_input(uv + vec2(-inner.x,  inner.y)) * 0.075;
    accum += sample_input(uv + vec2( inner.x, -inner.y)) * 0.075;
    accum += sample_input(uv + vec2(-inner.x, -inner.y)) * 0.075;

    accum += sample_input(uv + vec2( outer.x,  0.0)) * 0.025;
    accum += sample_input(uv + vec2(-outer.x,  0.0)) * 0.025;
    accum += sample_input(uv + vec2( 0.0,  outer.y)) * 0.025;
    accum += sample_input(uv + vec2( 0.0, -outer.y)) * 0.025;
    accum += sample_input(uv + vec2( outer.x,  outer.y)) * 0.025;
    accum += sample_input(uv + vec2(-outer.x,  outer.y)) * 0.025;
    accum += sample_input(uv + vec2( outer.x, -outer.y)) * 0.025;
    accum += sample_input(uv + vec2(-outer.x, -outer.y)) * 0.025;

    return accum;
}

void main()
{
    vec2 resolution = vec2(max(adsk_result_w, 1.0), max(adsk_result_h, 1.0));
    vec2 uv = gl_FragCoord.xy / resolution;

    vec4 source = sample_input(uv);

    float low_radius = min(fine_radius, coarse_radius);
    float high_radius = max(fine_radius, coarse_radius);
    high_radius = max(high_radius, low_radius + 0.001);

    vec4 low_blur = ring_blur(uv, low_radius);
    vec4 high_blur = ring_blur(uv, high_radius);

    vec3 band = low_blur.rgb - high_blur.rgb;
    float alpha_band = low_blur.a - high_blur.a;

    if (monochrome) {
        band = vec3(luminance(band));
    }

    vec3 shaped_band = shape_detail(band);

    vec3 enhanced = clamp(source.rgb + shaped_band, 0.0, 1.0);
    vec3 signed_detail = clamp(shaped_band + vec3(0.5), 0.0, 1.0);
    vec3 absolute_detail = clamp(abs(shaped_band), 0.0, 1.0);

    vec3 filtered = enhanced;
    if (output_mode == 1) {
        filtered = signed_detail;
    } else if (output_mode == 2) {
        filtered = absolute_detail;
    }

    vec3 rgb = mix(source.rgb, filtered, clamp(mix_amount, 0.0, 1.0));

    float alpha = source.a;
    if (affect_alpha) {
        float shaped_alpha_band = shape_detail(alpha_band);
        float alpha_filtered = alpha;
        if (output_mode == 0) {
            alpha_filtered = clamp(source.a + shaped_alpha_band, 0.0, 1.0);
        } else if (output_mode == 1) {
            alpha_filtered = clamp(shaped_alpha_band + 0.5, 0.0, 1.0);
        } else if (output_mode == 2) {
            alpha_filtered = clamp(abs(shaped_alpha_band), 0.0, 1.0);
        }

        alpha = mix(source.a, alpha_filtered, clamp(mix_amount, 0.0, 1.0));
    }

    gl_FragColor = vec4(rgb, alpha);
}
