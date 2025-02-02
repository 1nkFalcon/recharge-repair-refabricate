if global.gameRunning {
	switch tutorialPhase {
		case 0:
			if global.playerEnergy > 80 {
				tutorialPhase++;
				instance_destroy(obj_tutorialwall1);
			}
			break;
		case 1:
			if !batteryTutorial && point_distance(obj_player.x,obj_player.y,tutorialSystem.x,tutorialSystem.y) < 256 {
				instance_create_depth(0,0,0,obj_component_display_battery)
				batteryTutorial = true;
			}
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
				var _y = tutorialSystem.y+64;
				var _t = tutorialSystem
				repeat (5) {
					with instance_create_layer(_x+random_range(-2,2),_y,"Instances_game",obj_enemy_basic) {
						target = _t;
					}
				}
				tutorialPhase++;
			}
			break;
		case 4:
			with obj_enemy_basic {
				movementMode = 1;
			}
			if instance_number(obj_enemy_basic) == 0 {
				tutorialPhase++;
				tutorialSystem.HP = 50;
				global.resistorUnlocked = true;
				instance_create_depth(0,0,0,obj_component_display_resistor);
			}
			break;
		case 5:
			if global.resistorCount > 0 {
				tutorialPhase++;
			}
			break;
		case 6:
			if tutorialSystem.HP > 50 {
				tutorialPhase++;
			}
			break;
		case 7:
			break;
	}
}

if keyboard_check(vk_f2) {
	skipHold++
	
	if skipHold >= 120 {
		instance_destroy();
	}
}