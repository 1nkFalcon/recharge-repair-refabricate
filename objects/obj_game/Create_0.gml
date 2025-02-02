mp_grid_clear_all(global.grid);
mp_grid_add_instances(global.grid, obj_wall, false);

goalTime = 10*60*60
step = 5*60*60;

waveSpawnCooldown = 0;
waveSpawnMaxCooldown = 50*60; // in seconds
waveSpawnAmount = 10;
passiveSpawnCooldown = 0;
passiveSpawnMaxCooldown = 240; // in frames

gamePhase = 0;

global.tankChance = 0;
global.sprayChance = 0;
global.siphonChance = 0;

downSystems = 0;
dangerTime = 0;
winTime = 0;