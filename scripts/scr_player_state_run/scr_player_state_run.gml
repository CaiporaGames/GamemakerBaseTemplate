function (_fsm) {
    var p = _fsm.owner;

    // Horizontal movement
    var move = keyboard_check(vk_right) - keyboard_check(vk_left);
    p.hspeed = move * 4;

    // Flip sprite
    if (move != 0) {
        p.image_xscale = sign(move);
    }

    // Jump
    if (keyboard_check_pressed(vk_space) && place_meeting(p.x, p.y + 1, oGround)) {
        p.vspeed = -8;
        _fsm.change("JUMP");
        return;
    }

    // Fall check (run off ledge)
    if (!place_meeting(p.x, p.y + 1, oGround)) {
        _fsm.change("FALL");
        return;
    }

    // Stop running
    if (move == 0) {
        _fsm.change("IDLE");
        return;
    }

    // Run animation
    p.sprite_index = spr_player_run;
    p.image_speed = 0.3;
}
