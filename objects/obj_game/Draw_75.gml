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
	
	var _seconds = string(floor((step % 3600)/60))
	while string_length(_seconds) < 2 {
		_seconds  = "0" + _seconds
	}
	
	var _str = "Game Over\n"
	_str = _str + "You survived " + string(floor(step/3600)) + " : " + _seconds + "\n"
	_str = _str + "Press F1 to restart. Better luck next time."
	draw_text(_guiWidth/2,256,_str);
} else if global.gameWin {
	var _guiWidth = display_get_gui_width();
	var _guiHeight = display_get_gui_height();
	draw_set_color(c_black);
	draw_set_alpha(0.8);
	draw_rectangle(0,0,_guiWidth,_guiHeight,false);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);
	draw_set_color(c_white);
	draw_set_alpha(1);

	var _str = "YOU ARE WIN!!!\n"
	_str = _str + "CONGRATULATIONS! THANKS FOR PLAYING!!\n"
	_str = _str + "Big thanks to @Mousiemal for some sprites and @outerwildsenjoyer for the music\n"
	_str = _str + "Game by @1nkFalcon. If you got this far, come say hi (on discord) :)\n"
	_str = _str + "\n(Remember if you have the game fullscreen, you can press F11 to toggle it. Also you can press F1 to restart the game and play again.)"
	draw_text(_guiWidth/2,256,_str);
}