if global.gameRunning {
	if messageTimer >= 60*10 {
		xtarget = -1024;
		if x <= -1024+4 {
			instance_destroy();
		}
	}

	messageTimer++;

	x += (xtarget - x)/8
	y += (ytarget - y)/8
}