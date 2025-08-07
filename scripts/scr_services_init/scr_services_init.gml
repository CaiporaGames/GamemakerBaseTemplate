/// @function scr_services_init()
/// @desc Initializes the global service registry map.

function scr_services_init() {
    global.Services = ds_map_create();
}
