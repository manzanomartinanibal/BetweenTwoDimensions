shader_type canvas_item;
render_mode blend_mix;

uniform float progress : hint_range(0, 1);
uniform bool starting ;

void fragment()
{
	
	float xFraction = fract(FRAGCOORD.x / 10.0);
    float yFraction = fract(FRAGCOORD.y / 10.0);
    vec2 iResolution = 1.0 / SCREEN_PIXEL_SIZE;
    // Normalized pixel coordinates (from 0 to 1)
    vec2 uv = FRAGCOORD.xy /iResolution.xy;
    
    float xDistance = abs(xFraction - 0.5);
    float yDistance = abs(yFraction - 0.5);
    
    if (xDistance + yDistance + uv.x + uv.y < progress * 2.9) {
        COLOR.a = (starting) ? 1.0 : 0.0;
    }
    else{
    	COLOR.a = (starting) ? 0.0 : 1.0;}
	}