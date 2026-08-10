shader_type spatial;
uniform vec4 original_color : source_color;
uniform sampler2D color_texture : filter_linear, source_color, hint_default_black;

vec3 hsv2rgb(vec3 c)
{
    vec4 K = vec4(1.0, 2.0 / 3.0, 1.0 / 3.0, 3.0);
    vec3 p = abs(fract(c.xxx + K.xyz) * 6.0 - K.www);
    return c.z * mix(K.xxx, clamp(p - K.xxx, 0.0, 1.0), c.y);
}

void fragment() {
	//ALBEDO = texture(ALBEDO, world_);
	float hue = (UV.x+UV.y) * 0.25 + mod(TIME * 0.5, 1.0);
	vec4 tex_color = original_color;
	vec4 color;
	color = texture(color_texture,UV);
	//float hue = -UV.y * 0.25 + mod(TIME * 0.25, 1.0);
	ALBEDO.rgb *= mix(color.rgb,hsv2rgb(vec3(hue,0.6, 1.0)),0.3);
}