function scr_player_state_run(_owner) {
    _owner.x += 4;

    if (!keyboard_check(vk_right)) {
        _owner.fsm.change("IDLE");
    }
}
