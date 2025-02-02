draw_self();

if shield > 0 {
	var _rad = 32*(1-exp(-(step%120)/30));
	draw_circle(x,y-32,_rad,true);
}

// battery above

var _cx = x;
var _cy = y - 80;

draw_rectangle(_cx-16-4,_cy-4-4,_cx+16+4,_cy+4+4,false);
draw_rectangle(_cx,_cy-3,_cx+16+6,_cy+3,false);
draw_set_color(c_black);
draw_rectangle(_cx-16-2,_cy-4-2,_cx+16+2,_cy+4+2,false);
draw_set_color(c_white);
draw_rectangle(_cx-16,_cy-4,_cx+32*(charge/100-0.5),_cy+4,false);