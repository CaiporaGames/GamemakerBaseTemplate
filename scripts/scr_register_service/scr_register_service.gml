/// @function scr_register_service(name, service)
/// @desc Registers a service in the global Services map.
/// @param name The string key for this service (e.g., "Audio", "Pool")
/// @param service The object, struct, or data to register

function scr_register_service(_name, _service) {
    if (!variable_global_exists("Services")) return;
    ds_map_add(global.Services, _name, _service);
}
