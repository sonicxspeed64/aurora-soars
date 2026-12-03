/// @description In The Beginning...

gradi = c_black
bgcol = c_white
if room = rmLevel1
{
bgcol = #d8b8f8//#E45C10
gradi = #9878f8//#FCA044

audio_stop_sound(mscAyudaLv1)
audio_play_sound(mscAyudaLv1,2,0)
}

instance_create_layer(0,0,"Instances",objInputs)

realviewx = 0
realviewy = 2880

global.paused = false

circular = 0 //effect when pressing the boost

global.step = 0

camyspeed = -1