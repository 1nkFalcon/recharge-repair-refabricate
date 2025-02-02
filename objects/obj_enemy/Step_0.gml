if global.gameRunning {
	if HP <= 0 {
		part_particles_create(global.particleSystem,x,y,global.particleA,50);
		audio_play_sound(snd_enemydeath,0,0);
		instance_destroy();
	}

	weaknessPenalty = 1-0.5*weakened
	if stunTime > 0 {
		weaknessPenalty = 0;
	}

	stunTime--;
}