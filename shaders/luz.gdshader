shader_type canvas_item;

uniform sampler2D screen_texture : hint_screen_texture, repeat_disable, filter_nearest;

uniform int active_color = 0;

void fragment()
{
	vec4 screen_color = texture(screen_texture, SCREEN_UV);
    vec4 color = vec4(1.0);

    if (active_color == 0)
        color = vec4(1.0, 0.0, 0.0, 1.0);
    else if (active_color == 1)
        color = vec4(0.0, 1.0, 0.0, 1.0);
    else
        color = vec4(0.0, 0.0, 1.0, 1.0);
	
	vec4 rect_color = color;

	COLOR.rgb = screen_color.rgb * rect_color.rgb;
    COLOR.a = rect_color.a; // Mantiene la opacidad original del nodo
}