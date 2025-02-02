// Inherit the parent event
event_inherited();

if global.gameRunning {
	if active {
		global.playerEnergy += (120-global.playerEnergy)/250;
		global.playerEnergy = min(100,global.playerEnergy);
		obj_player.sprite_index = spr_player_charging;
		var _dir = point_direction(obj_player.x,obj_player.y,x,y)
		obj_player.Xv += lengthdir_x(0.1,_dir);
		obj_player.Yv += lengthdir_y(0.1,_dir);
	}
}