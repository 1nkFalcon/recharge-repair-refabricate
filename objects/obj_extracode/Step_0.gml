if global.gameRunning {
	if keyboard_check_pressed(ord("1")) && global.batteryUnlocked {
		global.itemSelection = 0;
		audio_play_sound(snd_scroll,0,0);
	}
	if keyboard_check_pressed(ord("2")) && global.resistorUnlocked {
		global.itemSelection = 1;
		audio_play_sound(snd_scroll,0,0);
	}
	if keyboard_check_pressed(ord("3")) && global.capacitorUnlocked {
		global.itemSelection = 2;
		audio_play_sound(snd_scroll,0,0);
	}
	if keyboard_check_pressed(ord("4")) && global.inductorUnlocked {
		global.itemSelection = 3;
		audio_play_sound(snd_scroll,0,0);
	}
	
	var _unlocked = global.batteryUnlocked+global.resistorUnlocked+global.capacitorUnlocked+global.inductorUnlocked
	if mouse_wheel_up() {
		global.itemSelection += 1;
		global.itemSelection %= _unlocked;
		audio_play_sound(snd_scroll,0,0);
	}
	if mouse_wheel_down() {
		global.itemSelection -= 1;
		if global.itemSelection < 0 {
			global.itemSelection = _unlocked - 1;
		}
		audio_play_sound(snd_scroll,0,0);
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