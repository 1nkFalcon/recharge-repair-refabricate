tutorialPhase = 0;

function draw_arrow_towards(_x,_y,_tx,_ty) {
	var _dir = point_direction(_x,_y,_tx,_ty)
	var _dx = _x + lengthdir_x(32,_dir);
	var _dy = _y + lengthdir_y(32,_dir);
	draw_sprite_ext(spr_arrow,0,_dx,_dy,1,1,_dir,c_white,1);
}

tutorialCharger = inst_60B7E112;
tutorialFabricator = inst_538B00AE;
tutorialSystem = inst_9E70660;

tutorialSystem.charge = 40;

batteryTutorial = false;

skipHold = 0;