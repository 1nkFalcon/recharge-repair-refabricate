if global.gameRunning {
	if step % (60*60) == 0 {
		with instance_create_depth(0,0,0,obj_wavespawner) {
			target = instance_random(obj_system);
			enemies = 10;
		}
	}

	if step % (60*10) == 0 {
		spawn_enemy();
	}

	step++;
}