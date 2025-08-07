// === DEBUG MOVEMENT — move with arrow keys into the ground ===
if (keyboard_check(vk_left)) {
    if (!place_meeting(x - 1, y, oGround)) x -= 1;
}
if (keyboard_check(vk_right)) {
    if (!place_meeting(x + 1, y, oGround)) x += 1;
}
if (keyboard_check(vk_up)) {
    if (!place_meeting(x, y - 1, oGround)) y -= 1;
}
if (keyboard_check(vk_down)) {
    if (!place_meeting(x, y + 1, oGround)) y += 1;
}
