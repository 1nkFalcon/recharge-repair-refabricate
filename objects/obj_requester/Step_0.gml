event_inherited();

if global.gameRunning {
	if fabricationStatus == 1 {
		active = false;
		fabricationTime -= requestSpeed;
		if fabricationTime <= 0 {
			fabricationStatus = 2;
		}
	}
	if fabricationStatus == 2 {
		if active {
			global.batteryCount = give_element(batteryRequests,global.batteryCount,obj_battery);
			global.resistorCount = give_element(resistorRequests,global.resistorCount,obj_resistor);
			global.capacitorCount = give_element(capacitorRequests,global.capacitorCount,obj_capacitor);
			global.inductorCount = give_element(inductorRequests,global.inductorCount,obj_inductor);
			batteryRequests = 0;
			resistorRequests = 0;
			capacitorRequests = 0;
			inductorRequests = 0;
			totalRequests = 0;
			fabricationStatus = 0;
		}
		active = false;
	}

	if active {
		targetuiy = 256;
	} else {
		targetuiy = -128;
	}

	uiy += (targetuiy - uiy) / 12

	if active {
		var _mx = device_mouse_x_to_gui(0);
		var _my = device_mouse_y_to_gui(0);
		var _uix = display_get_gui_width()/2;
		hover = 0;
		if _my > uiy-uiheight/2+32 && _my < uiy-uiheight/2+32+64 {
			var _cx;
			for (var _i = 0; _i < 4; _i++) {
				_cx = _uix - uiwidth/2 + 64 + (_i)*96;
				if (_mx > _cx - 32 && _mx < _cx + 32) {
					hover = _i + 1;
				}
			}
			for (var _i = 0; _i < 2; _i++) {
				_cx = _uix + uiwidth/2 - 64 - (_i)*96;
				if (_mx > _cx - 32 && _mx < _cx + 32) {
					hover = _i + 5;
				}
			}
		}
	
		if mouse_check_button_pressed(mb_left) {
			switch hover {
				case 0:
					break;
				case 1:
					if totalRequests < 5 {
						batteryRequests++
						totalRequests++;
					}
					break;
				case 2:
					if totalRequests < 5 {
						resistorRequests++
						totalRequests++;
					}
					break;
				case 3:
					if totalRequests < 5 {
						capacitorRequests++
						totalRequests++;
					}
					break;
				case 4:
					if totalRequests < 5 {
						inductorRequests++
						totalRequests++;
					}
					break;
				case 5:
					fabricationMax = times[totalRequests]*60;
					fabricationTime = fabricationMax;
					fabricationStatus = 1;
					active = false;
					break;
				case 6:
					batteryRequests = 0;
					resistorRequests = 0;
					capacitorRequests = 0;
					inductorRequests = 0;
					totalRequests = 0;
					break;
			}
		}
	}
}