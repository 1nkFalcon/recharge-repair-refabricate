var _px = obj_player.x;
var _py = obj_player.y;

switch tutorialPhase {
	case 0:
		draw_arrow_towards(_px,_py,tutorialCharger.x,tutorialCharger.y);
		break;
	case 1:
		draw_arrow_towards(_px,_py,tutorialFabricator.x,tutorialFabricator.y);
		break;
	case 3:
	case 4:
		draw_arrow_towards(_px,_py,tutorialSystem.x,tutorialSystem.y);
		break;
}

with obj_enemy {
	draw_line(obj_player.x,obj_player.y,x,y);
}