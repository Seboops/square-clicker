shader_type canvas_item;
uniform float power;

varying vec4 color;
void vertex() {
	color = COLOR;
}

void fragment() {
	vec2 uv = UV;
	uv *= 2.0;
	uv -= 1.0;
	uv = vec2(abs( pow( uv.x, power) ), abs( pow( uv.y, power) ));
	float dist = sqrt((uv.x*uv.x) + (uv.y*uv.y));
	float square = 1.0-(dist);
	square = step(0,square);
	COLOR = vec4(color.r*COLOR.r,color.g*COLOR.g,color.b*COLOR.b,color.a * COLOR.a * square);
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
