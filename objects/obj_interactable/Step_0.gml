if global.gameRunning {
	if !active {
		if point_distance(x,y,obj_player.x,obj_player.y) < triggerDist {
			available = true;
			if mouse_check_button_pressed(mb_right) {
				active = true;
			}
		} else {
			available = false;
		}
	} else {
		if mouse_check_button_pressed(mb_right) {
			active = false;
		}
		if point_distance(x,y,obj_player.x,obj_player.y) >= triggerDist {
			active = false;
		}
	}

	step++;
}