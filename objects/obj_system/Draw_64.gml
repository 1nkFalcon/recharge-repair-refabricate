var _x = display_get_gui_width()-64;
var _y = 32 + displayIndex*64;

draw_set_color(c_black);
draw_set_alpha(0.8);
draw_rectangle(_x+32,_y-8,_x-284,_y+56,false);
draw_set_color(c_white);
draw_set_alpha(1)

draw_set_halign(fa_right);
draw_set_valign(fa_middle);

var _status = "";
var _worstStatus = max(hpStatus,chargeStatus)

if !accurate {
	_worstStatus = irandom(2);
}

if _worstStatus == 2 {
	_status = "[OFFLINE] "
} else if _worstStatus == 1 {
	_status = "[ERROR DETECTED] "
}

draw_text(_x,_y,_status + systemName);
var _chargexshake = irandom_range(-chargeShake,chargeShake);
var _chargeyshake = irandom_range(-chargeShake,chargeShake);

draw_rectangle(_x+4+_chargexshake,_y+16-4+_chargeyshake,_x-256-4+_chargexshake,_y+24+4+_chargeyshake,false);
draw_rectangle(_x-256+_chargexshake,_y+16+1+_chargeyshake,_x-256-8+_chargexshake,_y+24-1+_chargeyshake,false);
draw_set_color(c_black);
draw_rectangle(_x+2+_chargexshake,_y+16-2+_chargeyshake,_x-256-2+_chargexshake,_y+24+2+_chargeyshake,false);
set_color_bar(charge/100);

var _displayCharge = charge;
if !accurate {
	_displayCharge = irandom(100);
}

draw_rectangle(_x+_chargexshake,_y+16+_chargeyshake,_x-(256*_displayCharge/100)+_chargexshake,_y+24+_chargeyshake,false);

var _displayHp = HP;
if !accurate {
	_displayHp = irandom(100);
}

var _drawstr = "]"
var _disppercent = _displayHp / 100;
for (var _i = 1; _i > 0; _i-=0.05) {
	if _disppercent >= _i {
		_drawstr = "#" + _drawstr;
	} else {
		_drawstr = "." + _drawstr;
	}
}
_drawstr = " [" + _drawstr;

var _hpxshake = irandom_range(-hpShake,hpShake);
var _hpyshake = irandom_range(-hpShake,hpShake);

draw_set_color(c_white);
draw_text(_x+_hpxshake,_y+40+_hpyshake,_drawstr);
set_color_bar(HP/100);
draw_text(_x+_hpxshake-string_width(_drawstr),_y+40+_hpyshake,string(_displayHp) + "% HP");
draw_set_color(c_white);

// compass

_x = _x + 16;
_y = _y + 20;

draw_set_color(c_black);
draw_circle(_x,_y,8,false);
draw_set_color(c_white);

var _compassdir = point_direction(obj_player.x,obj_player.y,x,y);
draw_line_width(_x,_y,_x+lengthdir_x(8,_compassdir),_y+lengthdir_y(8,_compassdir),2);

draw_circle(_x,_y,8,true);