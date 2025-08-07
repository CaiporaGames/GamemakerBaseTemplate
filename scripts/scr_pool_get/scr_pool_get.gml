/// @function scr_pool_get(tag)
/// @desc Gets an inactive instance from the pool
/// @param tag The pool tag
/// @return The pooled instance or noone if all are active

function scr_pool_get(_tag) {
    if (!variable_global_exists("Pool")) return noone;

    var pool = global.Pool[_tag];
    if (!is_array(pool)) return noone;

    for (var i = 0; i < array_length(pool); i++) {
        if (!pool[i].active) {
            var inst = pool[i];
            inst.active = true;
            inst.visible = true;
            return inst;
        }
    }

    return noone;
}
