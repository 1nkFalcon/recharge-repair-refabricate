/// @description Insert description here
// You can write your code in this editor

// Inherit the parent event
event_inherited();

draw_set_color(c_black);
var _w = string_width("Charger");
draw_rectangle(x-_w/2-2,y-96+20,x+_w/2+2,y-96,false);
draw_set_color(c_white);

draw_set_halign(fa_center);
draw_text(x,y-96,"Charger");

if active {
	draw_set_color(c_yellow);
	draw_line(x,y-32,obj_player.x,obj_player.y)
	draw_set_color(c_white);
}