event_inherited();

if fabricationStatus >= 1 {
	var _cx = x;
	var _cy = y - 96;
	var _barWidth = 128;
	var _barHeight = 16;
	draw_rectangle(_cx-_barWidth/2-4,_cy-_barHeight-4,_cx+_barWidth/2+4,_cy+4,false);
	draw_set_color(c_black);
	draw_rectangle(_cx-_barWidth/2-2,_cy-_barHeight-2,_cx+_barWidth/2+2,_cy+2,false);
	draw_set_color(c_white);
	draw_rectangle(_cx-_barWidth/2,_cy-_barHeight,_cx+_barWidth*(0.5-fabricationTime/fabricationMax),_cy,false);
	
	if fabricationTime/fabricationMax <= 0 {
		draw_sprite(spr_go,0,x,y-128-16)
	}
}

draw_set_color(c_black);
var _w = string_width("Fabricator");
draw_rectangle(x-_w/2-2,y-96+20,x+_w/2+2,y-96,false);
draw_set_color(c_white);

draw_set_halign(fa_center);
draw_text(x,y-96,"Fabricator");