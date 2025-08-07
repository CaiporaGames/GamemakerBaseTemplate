/// @function scr_eventbus_subscribe(eventName, callback)
/// @desc Subscribes a callback to an event
/// @param eventName The event name (string)
/// @param callback The function or lambda to call when the event fires

function scr_eventbus_subscribe(_event, _callback) {
    if (!ds_map_exists(global.EventBus, _event)) {
        global.EventBus[? _event] = [];
    }

    array_push(global.EventBus[? _event], _callback);
}
