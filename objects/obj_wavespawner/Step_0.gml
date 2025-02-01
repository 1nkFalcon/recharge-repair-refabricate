if global.gameRunning {
	if step % 30 == 0 {
		spawn_enemy(target);
		enemies --;
		if enemies <= 0 {
			instance_destroy();
		}
	}

	step ++;
}