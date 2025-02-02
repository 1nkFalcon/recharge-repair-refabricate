// Inherit the parent event
event_inherited();

if global.gameRunning {
	move_collision(-0.5,2,function() {
		activeProjectile = false;
	})


	var _collinst = instance_place(x,y,obj_enemy);
	if instance_exists(_collinst) {
		_collinst.weakened = true;
	}

	if activeProjectile {
	
	} else {
		Xv *= 0.95;
		Yv *= 0.95;
		Rv *= 0.95;
	
		if point_distance(x,y,obj_player.x,obj_player.y) < 128 {
			var _dir = point_direction(x,y,obj_player.x,obj_player.y);
			Xv += lengthdir_x(0.3,_dir);
			Yv += lengthdir_y(0.3,_dir);
		}
	
		if place_meeting(x,y,obj_player) {
			global.resistorCount ++;
			instance_destroy();
		}
	}

	if place_meeting(x,y,obj_system) {
		var _inst = instance_nearest(x,y,obj_system)
		_inst.HP += 50;
		_inst.HP = min(100,_inst.HP);
		instance_destroy();
	}
}