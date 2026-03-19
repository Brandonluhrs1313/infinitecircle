/// @func world_to_screen(angle, radius)
/// Convierte posición angular a coordenadas de pantalla
function world_to_screen(angle, radius) {
    var cx = room_width / 2;
    var cy = room_height / 2;
    return {
        x: cx + cos(obj_world.world_angle + angle) * radius,
        y: cy + sin(obj_world.world_angle + angle) * radius
    };
}