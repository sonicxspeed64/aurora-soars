//draw_self()

for (X = 0; X < image_xscale; X ++)
{
draw_sprite_ext(sprCloudFluff,global.step,x+X*20,y,1,1,0,c_black,1)
draw_sprite_ext(sprCloudFluff,global.step,x+image_xscale*20-X*20,y+image_yscale*20,1,1,180,c_black,1)
}
for (Y = 0; Y < image_yscale; Y ++)
{
draw_sprite_ext(sprCloudFluff,global.step,x,y+image_yscale*20-Y*20,1,1,90,c_black,1)
draw_sprite_ext(sprCloudFluff,global.step,x+image_xscale*20,y+Y*20,1,1,270,c_black,1)
}