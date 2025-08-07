function (_fsm) {
    var p = _fsm.owner;

    // Allow horizontal control
    var move = keyboard_check(vk_right) - keyboard_check(vk_left);
    p.hspeed = move * 4;

    // Flip sprite
    if (move != 0) {
        p.image_xscale = sign(move);
    }

    // Transition to fall when vspeed is positive (falling)
    if (p.vspeed > 0) {
        _fsm.change("FALL");
        return;
    }

    // Jump animation
    p.sprite_index = spr_player_jump;
    p.image_speed = 0.2;
}
