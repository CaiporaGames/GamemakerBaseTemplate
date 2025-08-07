function (_fsm) {
    var p = _fsm.owner;

    // Move to run
    if (keyboard_check(vk_left) || keyboard_check(vk_right)) {
        _fsm.change("RUN");
        return;
    }

    // Jump
    if (keyboard_check_pressed(vk_space) && place_meeting(p.x, p.y + 1, oGround)) {
        p.vspeed = -8;
        _fsm.change("JUMP");
        return;
    }

    // Fall check (walk off edge)
    if (!place_meeting(p.x, p.y + 1, oGround)) {
        _fsm.change("FALL");
    }

    // Idle animation
    p.sprite_index = spr_player_idle;
    p.image_speed = 0.2;
}
