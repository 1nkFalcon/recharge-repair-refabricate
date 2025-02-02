var _surfwidth = uiwidth;
var _surfheight = uiheight;
var _surfx = display_get_gui_width()/2;
var _uisurf = surface_create(_surfwidth,_surfheight)

surface_set_target(_uisurf);
draw_clear_alpha(c_black,1);
draw_rectangle(1,1,_surfwidth-2,_surfheight-2,1)

draw_set_halign(fa_right);
draw_set_valign(fa_bottom);

var _cx
var _cy = 64;
for (var _i = 0; _i < 4; _i++) {
	if [global.batteryUnlocked,global.resistorUnlocked,global.capacitorUnlocked,global.inductorUnlocked][_i] == false {
		continue;
	}
	_cx = 64+(_i)*96;
	draw_rectangle(_cx-32,_cy-32,_cx+32,_cy+32,true);
	if hover == _i+1 {
		draw_rectangle(_cx-31,_cy-31,_cx+31,_cy+31,true);
	}
	draw_sprite_ext([spr_battery,spr_resistor,spr_capacitor,spr_inductor][_i],0,_cx,_cy,2,2,0,c_white,1);
	draw_text(_cx+32,_cy+32,string([batteryRequests,resistorRequests,capacitorRequests,inductorRequests][_i]));
}

for (var _i = 0; _i < 2; _i++) {
	_cx = _surfwidth - 64 - (_i)*96;
	draw_rectangle(_cx-32,_cy-32,_cx+32,_cy+32,true);
	if hover == _i+5 {
		draw_rectangle(_cx-31,_cy-31,_cx+31,_cy+31,true);
	}
	draw_sprite_ext([spr_go,spr_reset][_i],0,_cx,_cy,2,2,0,c_white,1);
}

draw_set_halign(fa_left);
draw_set_valign(fa_middle);
var _count = batteryRequests+resistorRequests+capacitorRequests+inductorRequests
var _str = string(_count) + " / " + string(global.fabricationCap) + " REQUESTED, EST. FABRICATION TIME: " + string(times[_count]/requestSpeed) + " SECONDS"
draw_text(32,_surfheight-32,_str)

surface_reset_target();
draw_surface(_uisurf,_surfx-_surfwidth/2,uiy-_surfheight/2);
surface_free(_uisurf);