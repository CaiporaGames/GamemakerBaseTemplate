/// @function scr_pool_create(tag, object_index, size)
/// @desc Initializes a pool of inactive instances of a given object type.
/// @param tag The string tag for this pool
/// @param object_index The object to instantiate (e.g., oBullet)
/// @param size The number of pre-instantiated objects

function scr_pool_create(_tag, _obj, _size) {
    if (!variable_global_exists("Pool")) {
        global.Pool = ds_map_create(); // ✅ MUST be a ds_map, not struct
    }

    var pool = [];

    for (var i = 0; i < _size; i++) {
        var inst = instance_create_layer(-1000, -1000, "Instances", _obj);
        inst.active = false;
        inst.visible = false;
        inst.poolTag = _tag;
        array_push(pool, inst);
    }

    ds_map_add(global.Pool, _tag, pool); // ✅ Safer than struct-style access
}
