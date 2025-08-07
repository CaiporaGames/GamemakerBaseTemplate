function FSM(_owner) constructor {
    owner = _owner;
    states = ds_map_create();
    current = "";
    callback = undefined;

    // Add a state
 add_state = function(state_name, state_func) {
    ds_map_add(states, state_name, state_func);
};

    // Change state
    change = function(_name) {
        if (ds_map_exists(states, _name)) {
            current = _name;
            callback = states[? _name];
        }
    };

    // Update current state
    update = function() {
        if (is_undefined(callback)) return;
        callback(self);
    };

    // Cleanup memory
    cleanup = function() {
        ds_map_destroy(states);
    };
}
