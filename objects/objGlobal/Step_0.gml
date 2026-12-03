/// @description There Was Nothing


realviewy += camyspeed
if realviewy < 0
realviewy = 0

var camy = camera_get_view_y(view_camera[0]);

camera_set_view_pos(view_camera[0],realviewx,realviewy)

if mouse_check_button_pressed(mb_left)
if mouse_x > 530 and mouse_x < 640
	and mouse_y > camy + 20 and mouse_y < camy+60
{
game_end()
audio_stop_all()
}

if circular > -1
circular --

global.step ++