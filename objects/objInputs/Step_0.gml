/// @description Insert description here
// You can write your code in this editor


if contshow > 0
contshow --

if global.DEBUG
{
if keyboard_check(vk_control)
{
if keyboard_check_pressed(ord("R"))
room_restart()
}

if keyboard_check(vk_shift)
game_set_speed(300, gamespeed_fps)
else if keyboard_check(vk_numpad2) or keyboard_check(vk_backspace)
{
game_set_speed(10, gamespeed_fps)
if keyboard_check(190) //dot
game_set_speed(3, gamespeed_fps)
}
else
game_set_speed(60, gamespeed_fps)
}