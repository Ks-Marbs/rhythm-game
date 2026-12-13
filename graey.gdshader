shader_type canvas_item;

// The rendered screen texture (used for post-processing)
uniform sampler2D screen_texture : hint_screen_texture, filter_linear_mipmap;

// The tint color for the monochrome effect
uniform vec4 mono_color : source_color = vec4(1.0, 1.0, 1.0, 0.2);

// Contrast control for the grayscale value
uniform float contrast : hint_range(0.5, 2.0) = 1.0;

void fragment() {
	float intensity = COLOR.a;
	vec4 screen_color = texture(screen_texture, SCREEN_UV);

	float gray = dot(screen_color.rgb, vec3(0.299, 0.587, 0.114));
	gray = (gray - 0.5) * contrast + 0.5;

	vec3 mono = gray * mono_color.rgb;
	vec3 final_color = mix(screen_color.rgb, mono, intensity);

	COLOR = vec4(final_color, screen_color.a);
}
