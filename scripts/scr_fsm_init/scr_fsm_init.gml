/// @function FSM(owner)
/// @desc Creates a new FSM struct that manages states for a given object.
/// @param owner The instance using the FSM.

function FSM(_owner) constructor {
    owner = _owner;
    current_state = undefined;
    state_map = ds_map_create();

    add_state = function(_name, _func) {
        ds_map_add(state_map, _name, _func);
    }

    change = function(_name) {
        if (ds_map_exists(state_map, _name)) {
            current_state = state_map[? _name];
        } else {
            show_debug_message("FSM: Unknown state '" + _name + "'");
        }
    }

    update = function() {
        if (is_undefined(current_state)) return;
        current_state(owner);
    }

    cleanup = function() {
        ds_map_destroy(state_map);
    }
}
