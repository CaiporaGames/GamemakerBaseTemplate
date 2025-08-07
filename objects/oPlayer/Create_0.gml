fsm = new FSM(id);
fsm.add_state("IDLE", scr_player_state_idle);
fsm.add_state("RUN", scr_player_state_run);
fsm.change("IDLE");

// Subscribe to an event
scr_eventbus_subscribe("player_jump", function(_) {
    show_debug_message("Player jumped!");
});
