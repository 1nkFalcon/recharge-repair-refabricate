bgParticles = part_system_create();
part_system_automatic_draw(bgParticles,false);
part_system_drawit(bgParticles);

starParticle1 = part_type_create();
part_type_alpha3(starParticle1,0,1,0);
part_type_shape(starParticle1,pt_shape_pixel);
part_type_color_hsv(starParticle1,0,255,255,255,255,255);
part_type_life(starParticle1,60,120);

cameraWidth = camera_get_view_width(view_camera[0]);
cameraHeight = camera_get_view_height(view_camera[0]);