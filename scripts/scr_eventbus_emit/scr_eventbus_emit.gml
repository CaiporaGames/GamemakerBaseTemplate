/// @function scr_eventbus_emit(eventName, data)
/// @desc Emits an event with optional data
/// @param eventName The event name (string)
/// @param data Data to pass to each callback

function scr_eventbus_emit(_event, _data) {
    if (!ds_map_exists(global.EventBus, _event)) return;

    var listeners = global.EventBus[? _event];
    if (is_array(listeners)) {
        for (var i = 0; i < array_length(listeners); i++) {
            var callback = listeners[i];
            callback(_data);
        }
    }
}

