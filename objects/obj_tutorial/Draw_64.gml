var _text = "";

switch tutorialPhase {
	case 0:
		_text = "Welcome to Recharge_Repair_Fabricate_. Your player needs to be CHARGED in order to work. To charge yourself up, go to the charger and press (no need to hold) RMB while near it. You can press RMB while charging to stop. Follow the arrow to the YELLOW CHARGER (all chargers look the same). By the way, you can press F11 to toggle fullscreen."
		break;
	case 1:
		if !tutorialFabricator.active {
			_text = "Perfect! To leave the charger, press RMB. Once you're charged, you can press SPACE to DASH. In this game, you need to keep critical SYSTEMS both CHARGED and REPAIRED (notice how each system on the right has TWO bars). If a system runs out of HP or charge, it goes down. To recharge a system, you need to fabricate a battery. Go to the fabricator and press RMB to open it."
		} else {
			_text = "Great! Once you have this UI open, click a component to add it to be fabricated. You can request up to 5 components at once. Request some batteries and press the checkmark to confirm. You can also preset the reset button to clear your selection."
		}
		break;
	case 2:
		_text = "Components take time to fabricate. Once they're complete, press RMB on the fabricator to collect your fabricated components."
		break;
	case 3:
		_text = "Systems must remain CHARGED in order to function. Notice how your lighting system is low on charge? To fix that, walk up to it, and press LMB to throw a battery at it."
		break;
	case 4:
		_text = "Great job. Your batteries also happen to be your primary way of dealing with enemies. Press LMB to throw batteries at the enemies. Careful not to let them get used by the system. If you need more batteries, request more. You cannot hold any more than 5 of any component at once. Enemy projectiles DO hurt you, and this drains your CHARGE. Be careful :)";
		break;
	case 5:
		_text = "When enemies are on a system, they deal damage to it (go figure). When a system is damaged, it does not function as well, causing problems. To fix it, you need some resistors. Request some resistors from the fabricator.";
		break;
	case 6:
		_text = "You can switch the currently selected component by pressing 1 and 2 (and 3 and 4 later on). Now, go fix the system by throwing the resistor at it.";
		break;
	case 7:
		_text = "That's everything you should need. If 3 of your 5 systems go down for 10 seconds in a row, you lose. Survive for 10 minutes.\n\nTo finish the tutorial (and to skip the tutorial on future attempts), hold F2 for 2 seconds. Good luck~"
		break;
}

draw_set_color(c_black);
draw_rectangle(64,512,64+512,512+128,false);
draw_set_color(c_white);
draw_rectangle(64,512,64+512,512+128,true);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_text_ext(64+8,512+8,_text,16,512-16);