/// @description Insert description here
// You can write your code in this editor
global.resistorUnlocked = true;
with obj_system {
	HP = 100;
	charge = 100;
}
global.batteryCount = 5;
global.resistorCount = 5;
global.playerEnergy = 100;
instance_destroy(obj_tutorialwall1)
instance_destroy(obj_tutorialwall2)
instance_create_depth(0,0,0,obj_game);
instance_destroy();