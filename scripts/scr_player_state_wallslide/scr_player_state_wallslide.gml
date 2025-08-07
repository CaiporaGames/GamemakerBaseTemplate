function (_fsm) {
    var p = _fsm.owner;

    // Slow fall
    p.vspeed = min(p.vspeed, 1.5);

    // Exit if not touching wall anymore
    if (!place_meeting(p.x + sign(p.image_xscale), p.y, oWall)) {
        _fsm.change("FALL");
        return;
    }

    // Jump off wall
    if (keyboard_check_pressed(vk_space)) {
        p.vspeed = -8;
        p.hspeed = -sign(p.image_xscale) * 4; // wall jump opposite
        _fsm.change("JUMP");
        return;
    }

    // Wall slide animation
    p.sprite_index = spr_player_wallslide;
    p.image_speed = 0.2;
}
