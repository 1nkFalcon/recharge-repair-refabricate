/// @description Insert description here
// You can write your code in this editor

var _guiWidth = display_get_gui_width();

var _surf = surface_create(256+8,16+8);
surface_set_target(_surf);

draw_clear_alpha(c_white,1);
draw_set_color(c_black);
draw_rectangle(2,2,256+4+2,16+4+2,false);
draw_set_color(c_white);

var _minutes = string(floor((goalTime-step)/3600));
var _seconds = string(floor((goalTime-step)/60%60));

while string_length(_seconds) < 2 {
	_seconds = "0" + _seconds;
}
var _str = _minutes + " : " + _seconds + " UNTIL RESCUE"

draw_set_halign(fa_center);
draw_set_valign(fa_top);
draw_text(128+4,4,_str);

gpu_set_blendmode_ext_sepalpha(bm_inv_dest_color,bm_zero,bm_one,bm_one);
draw_rectangle(4,4,4+256*(1-step/goalTime),16+4,false);
gpu_set_blendmode(bm_normal);

surface_reset_target();
draw_surface(_surf,32,512);
surface_free(_surf);

draw_set_color(c_black);
draw_set_alpha(0.8);
draw_rectangle(_guiWidth-512,512-4,_guiWidth-64,512+32+4,false);
draw_set_alpha(1);

draw_set_color(c_white);

var _systemShake = downSystems;
var _shakex = irandom_range(-_systemShake,_systemShake);
var _shakey = irandom_range(-_systemShake,_systemShake);
draw_set_halign(fa_right);
_str = string(downSystems) + " / 5 SYSTEMS DOWN\n";
switch downSystems {
	case 0:
		_str = _str + "IF 3 GO DOWN FOR 10 SECONDS IN A ROW, YOU LOSE"
		break;
	case 1:
		_str = _str + "SOMETHING'S DOWN. BETTER FIX IT."
		break;
	case 2:
		_str = _str + "IF ONE MORE GOES DOWN, YOU'RE IN TROUBLE."
		break;
	case 3:
		_str = _str + "YOU'RE RUNNING OUT OF TIME~"
		break;
	case 4:
		_str = _str + "IT'S BASICALLY OVER. RIP. GG."
		break;
	case 5:
		_str = _str + "..."
		break;
}
draw_text(_guiWidth-64,512,_str);

if step >= goalTime {
	draw_set_color(c_black);
	draw_rectangle(_guiWidth/2-320,128-32,_guiWidth/2+320,128+32,0);
	draw_set_color(c_white);
	draw_rectangle(_guiWidth/2-320,128-32,_guiWidth/2+320,128+32,1);
	draw_set_halign(fa_center);
	draw_set_valign(fa_bottom);
	_str = string(10-winTime/60) + " SECONDS UNTIL EXTRACTION"
	draw_text_transformed(_guiWidth/2,128,_str,2,2,0)
	_str = "ALL 5 SYSTEMS NEED TO BE FUNCTIONAL TO EXTRACT :)"
	draw_text_transformed(_guiWidth/2,160,_str,1,1,0)
}

if downSystems >= 3 {
	draw_set_color(c_black);
	draw_rectangle(_guiWidth/2-320,128-32,_guiWidth/2+320,128+32,0);
	draw_set_color(c_white);
	draw_rectangle(_guiWidth/2-320,128-32,_guiWidth/2+320,128+32,1);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	_str = string(10-dangerTime/60) + " SECONDS LEFT"
	draw_text_transformed(_guiWidth/2,128,_str,4,4,0)
}