var _chargeshake = max(0,3*(30-global.playerEnergy)/30);
var _chargexshake = irandom_range(-_chargeshake,_chargeshake)
var _chargeyshake = irandom_range(-_chargeshake,_chargeshake)

draw_rectangle(32-8+_chargexshake,32-8+_chargeyshake,32+512+8+_chargexshake,32+32+8+_chargeyshake,false)
draw_rectangle(32+512+8+_chargexshake,32+4+_chargeyshake,32+512+16+_chargexshake,32+32-4+_chargeyshake,false)
draw_set_color(c_black);
draw_rectangle(32-4+_chargexshake,32-4+_chargeyshake,32+512+4+_chargexshake,32+32+4+_chargeyshake,false)
draw_set_color(make_color_hsv(85*global.playerEnergy/100,255,255));
draw_rectangle(32+_chargexshake,32+_chargeyshake,32+(512*global.playerEnergy/100)+_chargexshake,32+32+_chargeyshake,false)

draw_set_color(c_white);

var _x = 128;
var _y = 128;
var _boxsize = 22;
var _selectionsize = 4;

var _basewidth = 64*4
var _borderwidth = 4

draw_rectangle(_x-32-_borderwidth,_y-32-_borderwidth,_x+_basewidth-32+_borderwidth,_y+32+_borderwidth,false);
draw_set_color(c_black);
draw_rectangle(_x-32,_y-32,_x+_basewidth-32,_y+32,false);
draw_set_color(c_white);

for (var _i = 0; _i < 4; _i++) {
	if [global.batteryUnlocked,global.resistorUnlocked,global.capacitorUnlocked,global.inductorUnlocked][_i] == false {
		continue;
	}
	_x = 128 + _i * 64;
	var _sprite = [spr_battery,spr_resistor,spr_capacitor,spr_inductor][_i];
	_borderwidth = 1;
	if global.itemSelection == _i {
		_borderwidth = _selectionsize
	}
	draw_rectangle(_x-_boxsize-_borderwidth,_y-_boxsize-_borderwidth,_x+_boxsize+_borderwidth,_y+_boxsize+_borderwidth,false);
	draw_set_color(c_black);
	draw_rectangle(_x-_boxsize,_y-_boxsize,_x+_boxsize,_y+_boxsize,false);
	draw_set_color(c_white);
	draw_sprite(_sprite,0,_x,_y);
	draw_set_font(fnt_main);
	draw_set_valign(fa_bottom);
	draw_set_halign(fa_right);
	var _count = [global.batteryCount,global.resistorCount,global.capacitorCount,global.inductorCount][_i];
	draw_text(_x+16+4,_y+16+4,string(_count))
	for (var _j = 0; _j < _count; _j++) {
		var _x2 = _x + 6 * (_j-2.5);
		var _y2 = _y + 48;
		draw_rectangle(_x2-2,_y2-2,_x2+2,_y2+2,false);
	}
}