event_inherited();

if global.gameRunning {
	if instance_exists(target) {
		if step % 60 == 0 {
			if !collision_line(x,y,obj_player.x,obj_player.y,obj_wall,false,false) && movementMode != 1 {
				movementMode = 2;
				path_end();
			} else if collision_line(x,y,target.x,target.y,obj_wall,false,false) {
				movementMode = 0;
				if mp_grid_path(global.grid, path, x, y, target.x, target.y+32, 1) {
					path_start(path, basepathspeed, 3, 0);
				}
			} else {
				path_end()
				movementMode = 1;
			}
		}
		path_speed = basepathspeed * weaknessPenalty;
		if movementMode == 0 {
			image_angle = direction;
		} else {
			var _t = target;
			if movementMode == 2 {
				_t = obj_player;
			}
			var _targetDir = point_direction(x,y,_t.x,_t.y);
			image_angle = _targetDir;
			var _targetDist = point_distance(x,y,_t.x,_t.y);
			var _sign = 1;
			if _targetDist < 128 {
				_sign = -1;
			}
			Xv += lengthdir_x(_sign*baseacceleration*weaknessPenalty,_targetDir);
			Yv += lengthdir_y(_sign*baseacceleration*weaknessPenalty,_targetDir);
			y -= 1000000;
			var _closest = instance_nearest(x,y+1000000,obj_enemy);
			y += 1000000;
			if instance_exists(_closest) && _closest != id && point_distance(x,y,_closest.x,_closest.y) < 64 {
				var _closestDir = point_direction(x,y,_closest.x,_closest.y);
				Xv -= lengthdir_x(2*baseacceleration*weaknessPenalty,_closestDir);
				Yv -= lengthdir_y(2*baseacceleration*weaknessPenalty,_closestDir);
			}
			Xv *= 0.9;
			Yv *= 0.9;
			move_collision();
		
			if firingCooldown <= 0 {
				shoot_towards(_t,1,0.5);
				firingCooldown = 60;
			}
			firingCooldown -= weaknessPenalty;
		}

		step++;
	} else {
		target = instance_random(obj_system);
	}
} else {
	path_speed = 0;
}