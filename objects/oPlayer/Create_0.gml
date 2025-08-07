// Physics properties
gravity = 0;
hspeed = 0;
vspeed = 0;

fsm = new FSM(id);
show_debug_message("Adding IDLE...");
fsm.add_state("IDLE", scr_player_state_idle);
fsm.add_state("RUN", scr_player_state_run);
fsm.add_state("JUMP", scr_player_state_jump);
fsm.add_state("FALL", scr_player_state_fall);
fsm.add_state("WALLSLIDE", scr_player_state_wallslide);
fsm.change("IDLE");



// Subscribe to an event
scr_eventbus_subscribe("player_jump", function(_) {
    show_debug_message("Player jumped!");
});
