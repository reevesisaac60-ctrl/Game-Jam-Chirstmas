shader_type canvas_item;

uniform vec4 shadow_color : source_color = vec4(0.08, 0.05, 0.15, 0.55);
uniform vec2 shadow_size = vec2(0.32, 0.09);
uniform vec2 shadow_offset = vec2(0.0, 0.42);
uniform float edge_softness : hint_range(0.0, 0.05) = 0.008;

void fragment() {
	vec4 sprite = texture(TEXTURE, UV);
	
	vec2 centered_uv = (UV - vec2(0.5) - shadow_offset) / shadow_size;
	float dist = length(centered_uv);
	
	float shadow_alpha = 1.0 - smoothstep(1.0 - edge_softness, 1.0, dist);
	vec4 shadow = vec4(shadow_color.rgb, shadow_color.a * shadow_alpha);
	
	COLOR = mix(shadow, sprite, sprite.a);
}