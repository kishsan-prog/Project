void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec3 paint = vec3(uv.x, uv.y, 1.0);
    vec3 bg = vec3(0.07, 0.06, 0.18); 
    vec2 center = vec2(0.5 + 0.2 * sin(iTime * 2.0), 0.5);
    vec2 point = (uv - center) * vec2(iResolution.x / iResolution.y, 1.0);
    float circle = 1.0 - smoothstep(0.24, 0.25, length(point));
    float glow = 0.5;
    fragColor = vec4(paint * circle + glow * paint, 5.0);
    vec3 finalColor = mix(bg, paint, circle);
    fragColor = vec4(finalColor, 1.0);
}
