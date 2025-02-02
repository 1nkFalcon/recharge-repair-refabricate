if global.gameOver {
	var _guiWidth = display_get_gui_width();
	var _guiHeight = display_get_gui_height();
	draw_set_color(c_black);
	draw_set_alpha(0.8);
	draw_rectangle(0,0,_guiWidth,_guiHeight,false);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_color(c_white);
	draw_set_alpha(1);

	var _str = "Game Over\n"
	_str = _str + "You survived " + string(floor(step/3600)) + " : " + string(floor((step % 3600)/60)) + "\n"
	_str = _str + "Press F1 to restart. Better luck next time."
	draw_text(_guiWidth/2,256,_str);
}