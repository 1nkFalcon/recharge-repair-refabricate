// Inherit the parent event
event_inherited();

if global.gameRunning {
	var _accuracyProbability = 1;
	switch totalStatus {
		case 0:
			accuracyDuration = 60;
			break;
		case 1:
			accuracyDuration -= 1;
			break;
		case 2:
			accuracyDuration -= 3;
			break;
	}

	if accuracyDuration < 0 {
		with obj_system {
			accurate = false;
		}
		if inaccuracyCooldown < 0 {
			inaccuracyCooldown = irandom_range(1*60,3*60);
			accuracyDuration = 120;
		}
		inaccuracyCooldown --;
	} else {
		with obj_system {
			accurate = true;
		}
	}

	accuracyDuration --;
}