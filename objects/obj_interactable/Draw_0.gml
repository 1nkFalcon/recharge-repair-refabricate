if available {
	var _cx = x;
	var _cy = y - 32;
	
	var _ox, _oy;
	
	var _oangle = step
	
	for (var _i = 0; _i < 360; _i += 90) {
		_ox = _cx + lengthdir_x(64,_oangle+_i);
		_oy = _cy + lengthdir_y(64,_oangle+_i);
		draw_line(_cx,_cy,_ox,_oy);
	}
}

draw_self();