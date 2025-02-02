event_inherited();

requestSpeed = 1;

uiwidth = 512+128;
uiheight = 128+32

uiy = 0;
targetuiy = 512;

fabricationStatus = 0;
fabricationTime = 0;
fabricationMax = 0;

batteryRequests = 0;
resistorRequests = 0;
capacitorRequests = 0;
inductorRequests = 0;
totalRequests = 0;

function give_element(_requests,_val,_obj) {
	for (var _i = 0; _i < _requests && _val < 5; _i++) {
		var _total = _val + instance_number(_obj);
		if _total >= 5 {
			instance_destroy(instance_random(_obj));
		}
		_val ++;
	}
	return _val;
}

hover = 0;

times = [0,3,4,5,6,7,7.5,8,8.3,8.7,9];