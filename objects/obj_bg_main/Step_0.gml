repeat (4) {
	part_particles_create(bgParticles,irandom(cameraWidth),irandom(cameraHeight),starParticle1,1);
}


part_system_automatic_update(global.particleSystem,global.gameRunning)