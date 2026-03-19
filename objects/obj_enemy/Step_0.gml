// obj_enemy - Step
my_angle += obj_world.rot_speed * 2;

var diff = my_angle - (pi/2);
while (diff >  pi) diff -= 2*pi;
while (diff < -pi) diff += 2*pi;

if (abs(diff) < 0.08 && hit_cooldown == 0) {
    if (obj_player.inv_frames == 0) {
        obj_player.hp--;
        obj_player.inv_frames = 90;
        if (obj_player.hp <= 0) {
            game_restart();
        }
    }
    hit_cooldown = 60;
}

if (hit_cooldown > 0) hit_cooldown--;

x = obj_world.WHEEL_CX + cos(my_angle) * wheel_r;
y = obj_world.WHEEL_CY + sin(my_angle) * wheel_r;