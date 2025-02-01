if place_meeting(x,y,obj_player) {
	var _xdiff = obj_teleporter_up.x - x;
	var _ydiff = obj_teleporter_up.y - y;
	
	obj_player.x += _xdiff;
	obj_player.y += _ydiff+64;
}