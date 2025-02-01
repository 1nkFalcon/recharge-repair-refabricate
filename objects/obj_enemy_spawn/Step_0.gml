if step % 30 == 0 {
	var _camerawidth = camera_get_view_width(view_camera[0]);
	var _cameraheight = camera_get_view_height(view_camera[0]);
	var _camerax = camera_get_view_x(view_camera[0])+_camerawidth/2;
	var _cameray = camera_get_view_y(view_camera[0])+_cameraheight/2;
	if abs(x - _camerax) < _camerawidth/2 || abs(y - _cameray) < _cameraheight/2 {
		active = false;
	} else {
		active = true;
	}
}

step++;