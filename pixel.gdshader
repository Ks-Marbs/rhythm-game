shader_type canvas_item;
uniform sampler2D existing_screen_texture: hint_screen_texture, filter_linear_mipmap;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec4 screen_color = texture(existing_screen_texture, SCREEN_UV);
	COLOR = screen_color;
	// Called for every pixel the material is visible on.
}
