// obj_world - Step
if (keyboard_check(vk_left))  rot_speed -= 0.003;
if (keyboard_check(vk_right)) rot_speed += 0.003;

rot_speed *= 0.96;

timer++;
var max_speed = 0.08 + (timer * 0.00005);
rot_speed = clamp(rot_speed, -max_speed, max_speed);

world_angle += rot_speed;

// Detectar vuelta completa
if (abs(world_angle - last_lap_angle) >= pi * 2) {
    lap++;
    last_lap_angle = world_angle;
    difficulty += 0.3;
}