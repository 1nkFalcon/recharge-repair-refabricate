// Inherit the parent event
event_inherited();

if global.gameRunning {
	switch totalStatus {
		case 0:
			break;
		case 1:
			gravityCooldown -= 0.5;
			break;
		case 2:
			gravityCooldown -= 1;
			break;
	}

	if gravityCooldown <= 0 {
		send_message("[WARNING] ARTIFICIAL GRAVITY DESTABILIZED")
		audio_play_sound(snd_gravity,0,0);
		gravityCooldown = 60*15;
		gravityDirection = irandom_new(3,gravityDirection);
		gravityDuration = 120;
	}

	if gravityDuration >= 0 {
		var _xg = 2*(gravityDirection % 2) * sign(gravityDirection-1.5);
		var _yg = 2*((gravityDirection+1) % 2) * sign(gravityDirection-1.5);
	
		with obj_player {
			Xv += _xg;
			Yv += _yg;
		}
	}

	gravityDuration--;
}