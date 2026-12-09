void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec3 paint = 0.5 + 0.5 * cos(iTime + uv.xyx + vec3(0.0, 2.0, 4.0));
    vec3 bg = vec3(0.07, 0.06, 0.18); 
    vec2 point = (uv - 0.5) * vec2(iResolution.x / iResolution.y, 1.0);
    float radius = 0.25 + 0.03 * sin(iTime * 2.0);
    float d = length(point) - radius;
    float aa = 1.5 / iResolution.y;
    float circle = 1.0 - smoothstep(-aa, aa, d);
    vec3 finalColor = mix(bg, paint, circle);
    fragColor = vec4(finalColor, 1.0);
}
