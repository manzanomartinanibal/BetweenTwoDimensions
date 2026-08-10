shader_type canvas_item;

uniform float luminance_cutoff: hint_range(-0.01, 1.0) = 0.0;
uniform bool invert = false;
uniform sampler2D mask_texture : repeat_enable, filter_nearest;
uniform sampler2D display_texture : repeat_enable, filter_nearest;
uniform vec4 color_tint : source_color;

void fragment() {
	vec4 sample_color = texture(mask_texture, UV);
	vec4 texture_sample = texture(display_texture, UV);
	vec4 texture_color = texture_sample * color_tint;
	float luminance = dot(sample_color.rgb, vec3(0.2126, 0.7152, 0.0722));
	bool filter = luminance > luminance_cutoff;
	
	if (invert) {
		filter = !filter;
	}
	if (filter) {
		COLOR = texture_color;
	} else {
		COLOR = vec4(1.0, 1.0, 1.0, 0.0) * texture_color;
	}
}
