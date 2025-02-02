// Inherit the parent event
event_inherited();

if global.gameRunning {
	move_collision(-0.5,2,function() {
		activeProjectile = false;
	})

	if activeProjectile {
		var _collinst = instance_place(x,y,obj_enemy);
		if instance_exists(_collinst) {
			_collinst.HP -= 1;
			Xv *= -0.5;
			Yv *= -0.5;
			activeProjectile = false;
		}
	} else {
		var _collinst = instance_place(x,y,obj_enemy);
		if instance_exists(_collinst) && point_distance(0,0,Xv,Yv) > 1 {
			_collinst.HP -= 1;
		}
	
		Xv *= 0.95;
		Yv *= 0.95;
		Rv *= 0.95;
	
		if point_distance(x,y,obj_player.x,obj_player.y) < 128 {
			var _dir = point_direction(x,y,obj_player.x,obj_player.y);
			Xv += lengthdir_x(0.3,_dir);
			Yv += lengthdir_y(0.3,_dir);
		}
	
		if place_meeting(x,y,obj_player) {
			global.batteryCount ++;
			instance_destroy();
		}
	}

	if place_meeting(x,y,obj_system) {
		var _inst = instance_nearest(x,y,obj_system)
		_inst.charge += 40;
		_inst.charge = min(100,_inst.charge);
		instance_destroy();
	}
}