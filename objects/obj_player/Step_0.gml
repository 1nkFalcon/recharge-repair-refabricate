if global.gameRunning {
	var _camerax = camera_get_view_x(view_camera[0]);
	var _cameray = camera_get_view_y(view_camera[0]);

	var _targetcamerax = x-1366/2;
	var _targetcameray = y-768/2;

	_camerax += (_targetcamerax - _camerax)/8
	_cameray += (_targetcameray - _cameray)/8
	
	global.cameraShake = min(5,global.cameraShake);
	var _shakex = random_range(-global.cameraShake,global.cameraShake)
	var _shakey = random_range(-global.cameraShake,global.cameraShake)
	global.cameraShake = max(0,global.cameraShake-0.05);
	
	camera_set_view_pos(view_camera[0],_camerax+_shakex,_cameray+_shakey);

	var _xinput = keyboard_check(ord("D"))-keyboard_check(ord("A"));
	var _yinput = keyboard_check(ord("S"))-keyboard_check(ord("W"));
	var _shootinput = mouse_check_button(mb_left);
	
	if global.playerEnergy <= 0 {
		_xinput *= 0.6;
		_yinput *= 0.6;
		if audio_is_playing(snd_walk) {
			audio_stop_sound(snd_walk);
		}
		if _xinput != 0 || _yinput != 0 {
			if !audio_is_playing(snd_walk2) {
				audio_play_sound(snd_walk2,0,1);
			}
		} else {
			audio_stop_sound(snd_walk2);
		}
	} else {
		if audio_is_playing(snd_walk2) {
			audio_stop_sound(snd_walk2);
		}
		if _xinput != 0 || _yinput != 0 {
			if !audio_is_playing(snd_walk) {
				audio_play_sound(snd_walk,0,1);
			}
		} else {
			audio_stop_sound(snd_walk);
		}
	}

	var _activeinteractable = false;
	with obj_interactable {
		_activeinteractable = max(_activeinteractable,active);
	}

	if _activeinteractable {
		_xinput = 0;
		_yinput = 0;
		_shootinput = 0;
	}

	switch controlRotation {
		case 1:
			var _temp = _xinput;
			_xinput = -_yinput;
			_yinput = _temp;
			break;
		case 2:
			_xinput = -_xinput;
			_yinput = -_yinput;
			break;
		case 3:
			var _temp = _xinput;
			_xinput = _yinput;
			_yinput = -_temp;
			break;
	}

	if dashCooldown <= 0 {
		if keyboard_check_pressed(vk_space)&&global.playerEnergy>0 {
			Xv = dashSpeed*_xinput;
			Yv = dashSpeed*_yinput;
		
			dashCooldown = dashDuration
		} else {
			Xv += _xinput*movespeed;
			Yv += _yinput*movespeed;
		
			if _xinput > 0 {
				sprite_index = spr_player_right;
			} else if _xinput < 0 {
				sprite_index = spr_player_left;
			} else {
				if _yinput > 0 {
					sprite_index = spr_player_down;
				} else if _yinput < 0 {
					sprite_index = spr_player_up;
				} else {
					image_index = 0;
				}
			}

			Xv *= decceleration;
			Yv *= decceleration;
		}
	}

	move_collision();

	if _shootinput && [global.batteryCount,global.resistorCount,global.capacitorCount,global.inductorCount][global.itemSelection] && firingCooldown <= 0 {
		var _dir = point_direction(x,y,mouse_x,mouse_y);
		switch global.itemSelection {
			case 0: // batteries
				with instance_create_depth(x,y,depth,obj_battery) {
					Xv = lengthdir_x(10,_dir);
					Yv = lengthdir_y(10,_dir);
				}
				firingCooldown = 30;
				global.batteryCount--;
				break;
			case 1: // resistors
				with instance_create_depth(x,y,depth,obj_resistor) {
					Xv = lengthdir_x(4,_dir);
					Yv = lengthdir_y(4,_dir);
				}
				firingCooldown = 20;
				global.resistorCount--;
				break;
			case 2: // capacitor
				with instance_create_depth(x,y,depth,obj_capacitor) {
					Xv = lengthdir_x(12,_dir);
					Yv = lengthdir_y(12,_dir);
				}
				firingCooldown = 60;
				global.capacitorCount--;
				break;
			case 3: // inductors
				with instance_create_depth(x,y,depth,obj_inductor) {
					Xv = lengthdir_x(15,_dir);
					Yv = lengthdir_y(15,_dir);
				}
				firingCooldown = 20;
				global.inductorCount--;
				break;
		}
		audio_play_sound(snd_throw,0,0);
	}
	
	if instance_exists(obj_game) {
		global.playerEnergy -= 2/60;
	}
	global.playerEnergy = max(0,global.playerEnergy);

	dashCooldown--;
	firingCooldown--;
	
	if x < 0 || x > room_width || y > room_height || y < 0 {
		var _nearest = instance_nearest(x,y,obj_enemy_spawn) {
			x = _nearest.x;
			y = _nearest.y;
		}
	}
} else {
	image_index = 0;
}