// Inherit the parent event
event_inherited();

if global.gameRunning {
	switch totalStatus {
		case 0:
			obj_player.controlRotation = 0;
			break;
		case 1:
			controlSwitchCooldown -= 0.5;
			break;
		case 2:
			controlSwitchCooldown -= 1;
			break;
	}

	if controlSwitchCooldown <= 0 {
		obj_player.controlRotation = irandom_new(3,obj_player.controlRotation);
		send_message("[WARNING] MOVEMENT CALIBRATION LOST")
		controlSwitchCooldown = 60*10;
	}
}