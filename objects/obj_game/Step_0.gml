if global.gameRunning {
	if waveSpawnCooldown <= 0 {
		var _e = waveSpawnAmount
		with instance_create_depth(0,0,0,obj_wavespawner) {
			target = instance_random(obj_system);
			enemies = _e;
		}
		waveSpawnCooldown = waveSpawnMaxCooldown
	}

	if passiveSpawnCooldown <= 0 {
		spawn_enemy();
		passiveSpawnCooldown = passiveSpawnMaxCooldown;
	}
	
	switch gamePhase {
		case 0: // minutes 0-1
			if step >= 60*60 { // after minute 1
				global.tankChance = 0.2;
				waveSpawnAmount = 5;
				gamePhase++;
			}
			break;
		case 1: // minutes 1-2
			if step >= 2*60*60 { // after minute 2
				global.tankChance = 0.3;
				global.sprayChance = 0.4;
				instance_create_depth(0,0,0,obj_component_display_capacitor);
				global.capacitorUnlocked = true;
				global.fabricationCap = 7;
				waveSpawnAmount = 10;
				gamePhase++;
			}
			break;
		case 2: // minutes 2-3
			if step >= 2*60*60 { // after minute 3
				global.tankChance = 0.5;
				global.sprayChance = 0.4;
				waveSpawnAmount = 5;
				gamePhase++;
			}
			break;
		case 3: // minutes 3-4
			if step >= 3*60*60 { // after minute 4
				global.tankChance = 0.2;
				global.sprayChance = 0.1;
				waveSpawnAmount = 5;
				passiveSpawnMaxCooldown = 120;
				gamePhase++;
			}
			break;
		case 4: // minutes 4-5
			if step >= 4*60*60 { // after minute 5
				global.tankChance = 0.1;
				global.sprayChance = 0.1;
				global.siphonChance = 0.4;
				instance_create_depth(0,0,0,obj_component_display_inductors);
				global.inductorUnlocked = true; 
				global.fabricationCap = 10;
				waveSpawnAmount = 6;
				passiveSpawnMaxCooldown = 180;
				gamePhase++;
			}
			break;
		case 5: // minutes 5-8
			if step >= 8*60*60 { // after minute 8
				global.tankChance = 0.4;
				global.sprayChance = 0.5;
				global.siphonChance = 0.2;
				waveSpawnAmount = 12;
				passiveSpawnMaxCooldown = 120;
				gamePhase++;
			}
			break;
		case 6: // minutes 8-10
			break;
	}
	
	var _downSystems = 0;
	with obj_system {
		if totalStatus == 2 {
			_downSystems ++;
		}
	}
	downSystems = _downSystems;
	if downSystems >= 3 {
		if dangerTime % 60 == 0 {
			audio_play_sound(snd_systemalert,0,0,1,0,power(1.05,floor(dangerTime/60)+1));
		}
		if dangerTime >= 60*10 {
			global.gameRunning = false;
			global.gameOver = true;
			audio_stop_all();
			audio_play_sound(snd_end,0,0);
		}
		dangerTime++
	} else {
		if dangerTime > 0 {
			dangerTime--;
		}
	}
	
	if step >= goalTime && _downSystems == 0 {
		if dangerTime % 60 == 0 {
			audio_play_sound(snd_wintime,0,0,1,0,power(1.05,floor(winTime/60)+1));
		}
		winTime ++;
	}
	
	if winTime >= 60*10 {
		global.gameRunning = false;
		global.gameWin = true;
		audio_stop_all();
		audio_play_sound(snd_end,0,0);
	}
	
	passiveSpawnCooldown--;
	waveSpawnCooldown--;
	if step < goalTime {
		step++;
	}
}