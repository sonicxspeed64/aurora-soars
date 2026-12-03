/// @description Menus

if menu = -10
{
if slidetime > 0
slidetime --
else
{
menu = -9
}

//staraptor
if slidetime = 20
play_sfx(sndMegaStaraptor)
else if slidetime = 5
play_sfx(sndDramaticJump)
}
else if menu = -9
{
if slidetime < 8
slidetime ++
else
{
menu = -8
slidetime = 20
}
}
else if menu = -8
{
if slidetime < 100
slidetime += 300/slidetime
else
{
menu = -7
slidetime = 20
}
}
else if menu = -7
{
if slidetime > 0
slidetime --
else
{
menu = -6
slidetime = 20
}
}
else if menu = -6
{
if slidetime > 0
slidetime --
else
{
menu = -5
slidetime = 123
play_music(mscRuleTheWorld)
}
}
else if menu = -5
{
if slidetime > 0
slidetime --
else
{
if blackscreen < 1.5
blackscreen += 1/60
else
{
menu = -4
blackscreen = 0
layer_background_blend(layer_background_get_id(layer_get_id("Background")),c_black)
}
}
}
else if menu = -4
{
if global.Down = 2 and global.Down > global.Up
slidetime ++
else if global.Up = 2 and global.Up > global.Down
slidetime --

if slidetime < 0
slidetime = 0
else if slidetime > 4
slidetime = 4
else
{} //play sfx

if slidetime = 3 and global.Cancel = 2
{
ini_open("Ayuda.Win")

ini_write_real("Options","WinWidth",window_get_width())
ini_write_real("Options","WinX",window_get_x())
ini_write_real("Options","WinY",window_get_y())

ini_close()
}

if global.Confirm = 2
{
ini_open("Ayuda.Win")

if slidetime = 0 //play
{
audio_stop_sound(mscRuleTheWorld)

room = rmLevel1
}
else if slidetime = 1 //music
{
if global.volume[0] = 0
global.volume[0] = 1
else
global.volume[0] = 0

ini_write_real("Options","Music",global.volume[0])

audio_sound_gain(mscRuleTheWorld,global.volume[0],0)
audio_sound_gain(mscAyudaLv1,global.volume[0]*0.8,0)
}
else if slidetime = 2 //sfx
{
if global.volume[1] = 0
global.volume[1] = 1
else
global.volume[1] = 0

ini_write_real("Options","SFX",global.volume[1])

audio_sound_gain(sndMegaStaraptor,global.volume[1],0)
audio_sound_gain(sndDramaticJump,global.volume[1],0)
audio_sound_gain(sndCounterKick,global.volume[1],0)
audio_sound_gain(sndBoost,global.volume[1],0)
audio_sound_gain(sndHurt,global.volume[1],0)
audio_sound_gain(sndPoof,global.volume[1],0)
audio_sound_gain(sndBeep,global.volume[1],0)

play_sfx(sndBeep)
}
else if slidetime = 3 //screen
{


if window_get_fullscreen()
{
window_enable_borderless_fullscreen(false)
window_set_fullscreen(false)

alarm[0] = 3
}
else
{
window_enable_borderless_fullscreen(true)
window_set_fullscreen(true)
}

ini_write_real("Options","Full Screen",window_get_fullscreen())
}
else if slidetime = 4 //quit
{
audio_stop_all()
game_end()
}

ini_close()
}
}