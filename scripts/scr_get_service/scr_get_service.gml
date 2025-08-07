/// @function scr_get_service(name)
/// @desc Retrieves a service from the global Services map.
/// @param name The string key for the service
/// @return The service object or noone

function scr_get_service(_name) {
    if (!variable_global_exists("Services")) return noone;
    if (!ds_map_exists(global.Services, _name)) return noone;
    return global.Services[? _name];
}
