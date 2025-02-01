HP = 1;

firingCooldown = 0;

function shoot_towards(_inst,_speed,_damage=1) {
	if instance_exists(_inst) {
		var _dir = point_direction(x,y,_inst.x,_inst.y);
		with instance_create_layer(x,y,"Instances_game",obj_enemy_projectile) {
			Xv = lengthdir_x(_speed,_dir);
			Yv = lengthdir_y(_speed,_dir);
			damage = _damage;
		}
	}
}

weakened = false;
weaknessPenalty = 1;
stunTime = 0;