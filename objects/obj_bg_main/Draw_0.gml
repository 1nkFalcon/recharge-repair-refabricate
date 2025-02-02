var _camerax = camera_get_view_x(view_camera[0])
var _cameray = camera_get_view_y(view_camera[0])

//var _surffilter = surface_create(cameraWidth,cameraHeight);
var _surfmain = surface_create(cameraWidth,cameraHeight);

//surface_set_target(_surffilter);
//draw_clear_alpha(c_white,0);
//with obj_bgdrawer {
//	draw_sprite_ext(spr_bg_main,0,x-_camerax,y-_cameray,image_xscale,image_yscale,image_angle,c_white,1);
//}
//surface_reset_target();

surface_set_target(_surfmain);
draw_clear_alpha(c_black,1);
part_system_drawit(bgParticles);

//gpu_set_blendmode_ext(bm_zero,bm_src_alpha);
//draw_surface(_surffilter,0,0);
//gpu_set_blendmode(bm_normal);

surface_reset_target();

draw_surface(_surfmain,_camerax,_cameray);

surface_free(_surfmain);
//surface_free(_surffilter);