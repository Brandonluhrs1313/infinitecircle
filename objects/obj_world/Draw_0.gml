// obj_world - Draw Event
var segments = 64; // más = más smooth
var r = WHEEL_R;

draw_primitive_begin(pr_linestrip);
for (var i = 0; i <= segments; i++) {
    var a = (i / segments) * (2 * pi);
    draw_vertex(WHEEL_CX + cos(a) * r, WHEEL_CY + sin(a) * r);
}
draw_primitive_end();