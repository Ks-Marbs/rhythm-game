shader_type canvas_item;

uniform sampler2D existing_screen_texture: hint_screen_texture, filter_linear_mipmap;



void fragment() {
	vec4 col = texture(existing_screen_texture,SCREEN_UV);

	col = (vec4(1,1,1,2.0)-col)*COLOR.a;
	COLOR = col;

}
