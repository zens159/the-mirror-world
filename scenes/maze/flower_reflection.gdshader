shader_type canvas_item;

uniform vec3 flower_color = vec3(0.30588, 0.28627, 0.32157);
uniform vec4 glow_color : source_color = vec4(0.92, 0.82, 1.0, 1.0);
uniform float strength : hint_range(0.0, 1.0) = 0.0;

void fragment() {
	vec4 texel = texture(TEXTURE, UV);
	float is_flower = step(distance(texel.rgb, flower_color), 0.03);
	float pulse = 0.75 + 0.25 * sin(TIME * 4.0);
	COLOR = vec4(glow_color.rgb, glow_color.a * is_flower * pulse * strength);
}
