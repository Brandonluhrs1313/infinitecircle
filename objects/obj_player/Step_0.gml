// obj_player - Step

x = room_width/2  + cos(FIXED_ANGLE) * (wheel_r + jump_offset);
y = room_height/2 + sin(FIXED_ANGLE) * (wheel_r + jump_offset);

if (keyboard_check_pressed(vk_space) && !is_jumping) {
    jump_vel = -8;
    is_jumping = true;
}
if (is_jumping) {
    jump_vel += 0.4;
    jump_offset += jump_vel;
    if (jump_offset >= 0) {
        jump_offset = 0;
        jump_vel = 0;
        is_jumping = false;
    }
}

if (inv_frames > 0) inv_frames--;