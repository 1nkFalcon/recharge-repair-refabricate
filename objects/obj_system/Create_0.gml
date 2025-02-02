HP = 100;
charge = 100;

defense = 0;
shield = 0;

hpStatus = 0;
chargeStatus = 0;

totalStatus = 0;

hpShake = 0;
chargeShake = 0;

function set_shake_hp(_hploss) {
	hpShake += _hploss*2;
}

function set_color_bar(_val) {
	draw_set_color(make_color_hsv(85*_val,255,255));
}

decayRate = 1;
decayTimer = 0;
naturalDecay = 1/(60*3);

displayIndex = 0;

systemName = "ERROR"

accurate = true;

step = 0;