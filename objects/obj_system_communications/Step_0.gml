// Inherit the parent event
event_inherited();

if global.gameRunning {
	var _fixChance = 1;
	switch totalStatus {
		case 0:
			obj_player.controlRotation = 0;
			disruptionCooldown = 60*5;
			break;
		case 1:
			_fixChance = 0.7;
			calibrationCooldown --;
			disruptionCooldown --;
			break;
		case 2:
			_fixChance = 0.4;
			calibrationCooldown -= 0.5;
			disruptionCooldown --;
			break;
	}

	if disruptionCooldown <= 0 && obj_player.controlRotation == 0 {
		obj_player.controlRotation = 2;
		send_message("[WARNING] MOVEMENT CALIBRATION LOST")
		alarm[0] = 60;
		calibrationCooldown = 60*5;
	}
	if calibrationCooldown <= 0 && obj_player.controlRotation != 0 {
		if random(1) < _fixChance {
			obj_player.controlRotation = 0;
			disruptionCooldown = 20*60;
			send_message("MOVEMENT RECALIBRATED")
		} else {
			calibrationCooldown = 60*5;
			send_message("[ERROR] RECALIBRATION FAILED, ATTEMPTING RECALIBRATION")
		}
	}
}