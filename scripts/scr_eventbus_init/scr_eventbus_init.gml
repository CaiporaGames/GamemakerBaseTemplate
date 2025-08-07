/// @function scr_eventbus_init()
/// @desc Initializes the global event bus map

function scr_eventbus_init() {
    global.EventBus = ds_map_create();
}
