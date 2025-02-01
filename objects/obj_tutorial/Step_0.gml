if global.gameRunning {
	switch tutorialPhase {
		case 0:
			if global.playerEnergy > 80 {
				tutorialPhase++;
			}
			break;
		case 1:
			if tutorialFabricator.fabricationStatus != 0 {
				tutorialPhase++;
			}
			break;
		case 2:
			if global.batteryCount > 0 {
				tutorialPhase++;
			}
			break;
		case 3:
			if tutorialSystem.charge > 50 {
				var _x = tutorialSystem.x;
				var _y = tutorialSystem.y+16;
				repeat (5) {
					instance_create_layer(_x,_y,"Instances_game",obj_enemy_basic);
				}
				tutorialPhase++;
			}
			break;
		case 4:
			if instance_number(obj_enemy_basic) == 0 {
				tutorialPhase++;
			}
			break;
	}
}