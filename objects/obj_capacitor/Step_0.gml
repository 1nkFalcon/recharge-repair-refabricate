// Inherit the parent event
event_inherited();

if global.gameRunning {
	move_collision(0,2,function() {
		activeProjectile = false;
	})

	if !activeProjectile || place_meeting(x,y,obj_enemy) {
		var _x = x;
		var _y = y;
		var _dist, _angle;
		var _px, _py;
		with obj_enemy {
			_dist = point_distance(x,y,_x,_y);
			if point_distance(x,y,_x,_y) < 256 {
				_angle = point_direction(_x,_y,x,y);
				for (var _i = 0; _i < _dist; _i++) {
					_px = _x + lengthdir_x(_i,_angle);
					_py = _y + lengthdir_y(_i,_angle);
					part_particles_create(global.particleSystem,_px,_py,global.particleB,1);
				}
				HP -= 1;
			}
		}
		instance_destroy();
	}

	if place_meeting(x,y,obj_system) {
		var _inst = instance_nearest(x,y,obj_system)
		_inst.defense += 10;
		instance_destroy();
	}
}