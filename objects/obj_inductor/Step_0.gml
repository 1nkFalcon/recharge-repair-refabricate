// Inherit the parent event
event_inherited();

if global.gameRunning {
	move_collision(-0.5,2,function() {
		activeProjectile = false;
	})

	var _collinst = instance_place(x,y,obj_enemy);
	if instance_exists(_collinst) {
		_collinst.stunTime = 60;
	}

	var _dir = point_direction(x,y,obj_player.x,obj_player.y);
	Xv += lengthdir_x(0.5,_dir);
	Yv += lengthdir_y(0.5,_dir);

	if activeProjectile {
		if point_distance(x,y,obj_player.x,obj_player.y) > 128 {
			activeProjectile = false;
		}
	} else {
		if place_meeting(x,y,obj_player) {
			global.inductorCount ++;
			instance_destroy();
		}
	}

	if place_meeting(x,y,obj_system) {
		var _inst = instance_nearest(x,y,obj_system)
		_inst.shield = 60*45;
		instance_destroy();
	}
}