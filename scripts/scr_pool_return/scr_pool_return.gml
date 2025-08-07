/// @function scr_pool_return(instance)
/// @desc Returns the instance back to its pool (deactivates and hides it)
/// @param instance The instance to return

function scr_pool_return(_inst) {
    if (is_undefined(_inst)) return;

    _inst.active = false;
    _inst.visible = false;
    _inst.x = -1000;
    _inst.y = -1000;
}
