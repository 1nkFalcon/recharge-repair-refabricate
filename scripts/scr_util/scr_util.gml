function instance_random(_type) {
	if !instance_exists(_type) {
		return noone;
	}
	return instance_find(_type,irandom(instance_number(_type)-1))
}

function random_choice(_arr) {
	return _arr[irandom(array_length(_arr)-1)];
}

function send_message(_text) {
	with instance_create_depth(-1024,64,0,obj_message) {
		array_insert(global.messages,0,self);
		text = _text;
	}
}

function irandom_new(_range,_prev) {
	if _range == 0 {
		return 0;
	}
	var _newNum
	do {
		_newNum = irandom(_range);
	} until (_newNum != _prev);
	return _newNum;
}

function spawn_enemy(_target=noone) {
	var _validspawns = [];
	with obj_enemy_spawn {
		if active {
			array_push(_validspawns,id);
		}
	}
	
	with random_choice(_validspawns) {
		with instance_create_layer(x,y,"Instances_game",choose_enemy_type()) {
			target = _target;
		};
	}
}

function choose_enemy_type() {
	if random(1) < global.tankChance {
		return obj_enemy_tank;
	}
	if random(1) < global.sprayChance {
		return obj_enemy_spray;
	}
	if random(1) < global.siphonChance {
		return obj_enemy_siphon;
	}
	return obj_enemy_basic;
}