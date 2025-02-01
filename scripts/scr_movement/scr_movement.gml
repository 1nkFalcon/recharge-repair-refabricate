function move_collision(_bounce=0,_offset=0,_bouncefunct=function() {}) {
	if place_meeting(x+Xv,y,obj_wall) {
		while !place_meeting(x+sign(Xv),y,obj_wall) {
			x += sign(Xv);
		}
		x -= sign(Xv)*_offset;
		Xv *= _bounce;
		_bouncefunct();
	} else {
		x += Xv;
	}
	
	if place_meeting(x,y+Yv,obj_wall) {
		while !place_meeting(x,y+sign(Yv),obj_wall) {
			y += sign(Yv);
		}
		y -= sign(Yv)*_offset;
		Yv *= _bounce;
		_bouncefunct();
	} else {
		y += Yv;
	}
}