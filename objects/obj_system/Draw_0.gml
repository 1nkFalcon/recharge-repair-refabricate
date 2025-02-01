draw_self();

if shield > 0 {
	var _rad = 32*(1-exp(-(step%120)/30));
	draw_circle(x,y-32,_rad,true);
}