function (_fsm) {
    var p = _fsm.owner;

    var move = keyboard_check(vk_right) - keyboard_check(vk_left);
    p.hspeed = move * 4;

    if (move != 0) {
        p.image_xscale = sign(move);
    }

    // Landed on ground
    if (place_meeting(p.x, p.y + 1, oGround)) {
        _fsm.change("IDLE");
        return;
    }

    // Wall slide
    if ((keyboard_check(vk_right) && place_meeting(p.x + 1, p.y, oWall)) ||
        (keyboard_check(vk_left) && place_meeting(p.x - 1, p.y, oWall))) {
        _fsm.change("WALLSLIDE");
        return;
    }

    // Fall animation
    p.sprite_index = spr_player_fall;
    p.image_speed = 0.2;
}
