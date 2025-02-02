if global.gameRunning {
	if decayTimer <= 0 {
		decayRate = random_range(0.5,1.5);
		decayTimer = irandom_range(60*5,60*10);
	}

	switch hpStatus {
		case 0:
			if HP <= 50 {
				send_message("[WARNING] ERROR DETECTED IN " + string_upper(systemName))
				audio_play_sound(snd_alert1,0,0);
				hpStatus = 1;
			}
			break;
		case 1:
			if HP > 50 {
				send_message("[NOTICE] " + string_upper(systemName) + " ERROR RESOLVED")
				hpStatus = 0;
			} else if HP <= 0 {
				send_message("[CRITICAL WARNING] " + string_upper(systemName) + " OFFLINE")
				audio_play_sound(snd_alert2,0,0);
				hpStatus = 2;
			}
			break;
		case 2:
			if HP > 0 {
				send_message("[NOTICE] " + string_upper(systemName) + " BACK ONLINE")
				hpStatus = 1;
			}
			break;
	}

	switch chargeStatus {
		case 0:
			if charge <= 30 {
				send_message("[WARNING] " + string_upper(systemName) + " RUNNING ON LOW POWER")
				audio_play_sound(snd_alert1,0,0);
				chargeStatus = 1;
			}
			break;
		case 1:
			if charge > 30 {
				send_message("[NOTICE] " + string_upper(systemName) + " STANDARD POWER RESTORED")
				chargeStatus = 0;
			} else if charge <= 0 {
				send_message("[CRITICAL WARNING] " + string_upper(systemName) + " OUT OF POWER")
				audio_play_sound(snd_alert2,0,0);
				chargeStatus = 2;
			}
			break;
		case 2:
			if charge > 0 {
				send_message("[NOTICE] " + string_upper(systemName) + " POWERING UP")
				chargeStatus = 1;
			}
			break;
	}
	
	if random(2) < (1-HP/100) {
		part_particles_create(global.particleSystem,x,y-32,global.particleA,1)
	}

	if defense > 0 && step % 60 == 0 {
		var _inst = instance_nearest(x,y,obj_enemy)
		if instance_exists(_inst) {
			var _dist = point_distance(x,y,_inst.x,_inst.y);
			if _dist < 512 {
				var _angle = point_direction(x,y,_inst.x,_inst.y);
				var _px, _py;
				for (var _i = 0; _i < _dist; _i++) {
					_px = x + lengthdir_x(_i,_angle);
					_py = y + lengthdir_y(_i,_angle);
					part_particles_create(global.particleSystem,_px,_py,global.particleB,1);
				}
				_inst.HP -= 1;
				defense--;
			}
		}
	}

	totalStatus = max(hpStatus,chargeStatus);

	chargeShake = max(0,(50-charge)/10)
	if instance_exists(obj_game) {
		decayTimer--;
		charge -= naturalDecay*decayRate;
		charge = max(0,charge);
	}
	hpShake = max(0,hpShake - 2/60);
	hpShake = min(5,hpShake);
	step++;
	shield--;
}