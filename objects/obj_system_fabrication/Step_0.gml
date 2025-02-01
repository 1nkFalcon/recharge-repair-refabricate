// Inherit the parent event
event_inherited();

if global.gameRunning {
	var _fabricationSpeed = 1;
	switch totalStatus {
		case 1:
			_fabricationSpeed = 0.7;
			break;
		case 2:
			_fabricationSpeed = 0.4;
			break;
	}

	with obj_requester {
		requestSpeed = _fabricationSpeed;
	}

	gravityDuration--;
}