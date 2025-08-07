fsm.update();

if (keyboard_check_pressed(vk_space)) {
    scr_eventbus_emit("player_jump", null);
}
if (keyboard_check_pressed(ord("Z"))) {
    var b = scr_pool_get("bullet");
    if (b != noone) {
        b.x = x;
        b.y = y;
        b.direction = image_angle;
        b.speed = 8;
    }
}
