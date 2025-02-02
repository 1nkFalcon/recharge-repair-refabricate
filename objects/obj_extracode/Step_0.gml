if global.gameRunning {
	if keyboard_check_pressed(ord("1")) && global.batteryUnlocked {
		global.itemSelection = 0;
	}
	if keyboard_check_pressed(ord("2")) && global.resistorUnlocked {
		global.itemSelection = 1;
	}
	if keyboard_check_pressed(ord("3")) && global.capacitorUnlocked {
		global.itemSelection = 2;
	}
	if keyboard_check_pressed(ord("4")) && global.inductorUnlocked {
		global.itemSelection = 3;
	}

	for (var _i = 0; _i < array_length(global.messages); _i++) {
		if !instance_exists(global.messages[_i]) {
			array_delete(global.messages,_i,1);
			_i--;
		} else {
			with global.messages[_i] {
				ytarget = 256 + 32*_i;
			}
		}
	}

	step++;
}