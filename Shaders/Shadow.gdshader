shader_type canvas_item;

uniform vec4 ShadowColor : source_color = vec4(0.08, 0.05, 0.15, 0.55);
uniform vec2 ShadowSize = vec2(0.32, 0.09);
uniform vec2 ShadowOffset = vec2(0.0, 0.42);
uniform float EdgeSoftness : hint_range(0.0, 0.05) = 0.008;

void fragment() {
	vec4 Sprite = texture(TEXTURE, UV);
	
	vec2 CenteredUv = (UV - vec2(0.5) - ShadowOffset) / ShadowSize;
	float Dist = length(CenteredUv);
	
	float ShadowAlpha = 1.0 - smoothstep(1.0 - EdgeSoftness, 1.0, Dist);
	vec4 Shadow = vec4(ShadowColor.rgb, ShadowColor.a * ShadowAlpha);
	
	COLOR = mix(Shadow, Sprite, Sprite.a);
}