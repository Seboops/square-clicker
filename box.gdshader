shader_type canvas_item;
uniform vec4 color : source_color;
uniform float power;
void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec2 uv = UV;
	uv -= 1.0;
	uv = vec2(abs( pow( uv.x, power) ), abs( pow( uv.y, power) ));
	float dist = sqrt((uv.x*uv.x) + (uv.y*uv.y));
	float square = 1.0-(dist);
	square = step(0,square);
	COLOR = vec4(color.r,color.g,color.b,color.a * square);
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
