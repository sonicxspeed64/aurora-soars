
global.DEBUG = false

ini_open("Ayuda.Win")

global.cont = ini_read_real("Controls","Port",0)

var winw = ini_read_real("Options","WinWidth",16)

if winw = 16
{
var dispw = display_get_width();

if dispw < 1280
winw = 640
else if dispw < 1920
winw = 1280
else if dispw < 2560
winw = 1920
else if dispw < 3200
winw = 2560
else if dispw < 3840
winw = 3200
else
winw = 3840
}
else
{
window_center()
}

window_set_size(winw,winw*9/16)

global.volume[0] = ini_read_real("Options","Music",1)
global.volume[1] = ini_read_real("Options","SFX",1)

audio_sound_gain(mscRuleTheWorld,global.volume[0],0)
audio_sound_gain(mscAyudaLv1,global.volume[0]*0.8,0)

audio_sound_gain(sndMegaStaraptor,global.volume[1],0)
audio_sound_gain(sndDramaticJump,global.volume[1],0)
audio_sound_gain(sndCounterKick,global.volume[1],0)
audio_sound_gain(sndBoost,global.volume[1],0)
audio_sound_gain(sndHurt,global.volume[1],0)
audio_sound_gain(sndPoof,global.volume[1],0)
audio_sound_gain(sndBeep,global.volume[1],0)


if ini_read_real("Options","Full Screen",1)
{
window_enable_borderless_fullscreen(true)
window_set_fullscreen(true)
}

ini_close()