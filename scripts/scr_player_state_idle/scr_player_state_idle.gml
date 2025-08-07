/// @function scr_player_state_idle(owner)
function scr_player_state_idle(_owner) {
    if (keyboard_check(vk_right)) {
        _owner.fsm.change("RUN");
    }

    // Play idle animation, etc.
}
