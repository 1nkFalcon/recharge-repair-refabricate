if global.gameRunning {
	if place_meeting(x,y,obj_player) {
		if global.playerEnergy >= damage*50 {
			global.playerEnergy -= damage * 50;
		}
		global.cameraShake = 5;
		audio_play_sound(snd_damage,0,0);
		instance_destroy();
	} else {
		var _meetinst = instance_place(x,y,obj_system)

		if instance_exists(_meetinst) {
			if _meetinst.shield <= 0 {
				_meetinst.HP -= damage;
				_meetinst.HP = max(0,_meetinst.HP);
				_meetinst.set_shake_hp(damage);
			}
			instance_destroy();
		}
	}

	move_collision(0,0,function() {
		instance_destroy();
	})
}