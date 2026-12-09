void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec3 paint = vec3(uv.x, uv.y, 1.0);
    vec3 bg = vec3(0.07, 0.06, 0.18); 
    vec2 point = (uv - 0.5) * vec2(iResolution.x / iResolution.y, 1.0);
    float d = length(point) - 0.25;
    float circle = 1.0 - smoothstep(0.24, 0.25, length(point));
    vec3 finalColor = mix(bg, paint, circle);
    fragColor = vec4(finalColor, 1.0);
}
