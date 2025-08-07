function (_fsm) {
    var p = _fsm.owner;

    // Transition to RUN
    if (keyboard_check(vk_left) || keyboard_check(vk_right)) {
        _fsm.change("RUN");
        return;
    }

    // Transition to JUMP
    if (keyboard_check_pressed(vk_space) && place_meeting(p.x, p.y + 1, oGround)) {
        p.vspeed = -8;
        _fsm.change("JUMP");
        return;
    }

    // Transition to FALL if no ground below
    if (!place_meeting(p.x, p.y + 1, oGround)) {
        _fsm.change("FALL");
    }

    // Animation
    p.sprite_index = spr_player_idle;
    p.image_speed = 0.2;
}
