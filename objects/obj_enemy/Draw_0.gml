draw_self();

if stunTime > 0 {
	draw_sprite(spr_stunned,0,x,y-64);
} else if weakened {
	draw_sprite(spr_weakened,0,x,y-64);
}