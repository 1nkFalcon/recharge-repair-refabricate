if darkness > 0 {
	var _camerax = camera_get_view_x(view_camera[0])
	var _cameray = camera_get_view_y(view_camera[0])

	var _surfmain = surface_create(cameraWidth,cameraHeight);

	surface_set_target(_surfmain);

	var _playerrelx = obj_player.x-_camerax;
	var _playerrely = obj_player.y-_cameray;
	var _pointdir = point_direction(obj_player.x,obj_player.y,mouse_x,mouse_y);

	draw_clear_alpha(c_black,darkness);
	gpu_set_blendmode_ext(bm_one,bm_zero);
	draw_set_alpha(0);
	var _x2 = _playerrelx + lengthdir_x(1366,_pointdir+fov);
	var _y2 = _playerrely + lengthdir_y(1366,_pointdir+fov);
	var _x3 = _playerrelx + lengthdir_x(1366,_pointdir-fov);
	var _y3 = _playerrely + lengthdir_y(1366,_pointdir-fov);
	draw_triangle(_playerrelx,_playerrely,_x2,_y2,_x3,_y3,false);
	draw_circle(_playerrelx,_playerrely,128,false);
	surface_reset_target();
	draw_set_alpha(1);
	gpu_set_blendmode(bm_normal);

	draw_surface(_surfmain,_camerax,_cameray);
	surface_free(_surfmain);
}