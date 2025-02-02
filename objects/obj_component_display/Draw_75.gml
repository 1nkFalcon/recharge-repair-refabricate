/// @description Insert description here
// You can write your code in this editor
var _guiwidth = display_get_gui_width()
var _guiheight = display_get_gui_height()

draw_set_alpha(0.7);
draw_set_color(c_black);

draw_rectangle(0,0,_guiwidth,_guiheight,false);

draw_set_alpha(1);
draw_rectangle(32,32,256,64,false);

draw_set_color(c_white);

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_text_transformed(32,32,titleText,2,2,0);
draw_text(32,256,text);
draw_sprite_ext(drawSprite,0,512,64,4,4,0,c_white,1);

draw_text(32,512,"Hold LMB for "+string(timer/60)+"/3 seconds to continue");