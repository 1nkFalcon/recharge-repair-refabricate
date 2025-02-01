// Inherit the parent event
event_inherited();

if global.gameRunning {
	switch totalStatus {
		case 0:
			obj_lighting.targetDarkness = 0;
			break;
		case 1:
			obj_lighting.targetDarkness = 0.8;
			break;
		case 2:
			obj_lighting.targetDarkness = 1;
			break;
	}
}