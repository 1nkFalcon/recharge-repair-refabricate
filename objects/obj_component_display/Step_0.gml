/// @description Insert description here
// You can write your code in this editor
global.gameRunning = false;

if mouse_check_button(mb_left) {
	timer++;
	if timer >= 60*3 {
		global.gameRunning = true;
		instance_destroy();
	}
} else {
	if timer > 0 {
		timer--;
	}
}