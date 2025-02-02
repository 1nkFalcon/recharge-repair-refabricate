global.grid = mp_grid_create(0, 0, room_width / 32, room_height / 32, 32, 32);
mp_grid_add_instances(global.grid, obj_wall, false);

global.particleSystem = part_system_create_layer("Instances_particles",1);

global.particleA = part_type_create();
part_type_shape(global.particleA,pt_shape_pixel);
part_type_size(global.particleA,4,4,0,0);
part_type_color1(global.particleA,c_white);
part_type_alpha2(global.particleA,1,0);
part_type_speed(global.particleA,5,10,0,0);
part_type_direction(global.particleA,0,360,0,0);
part_type_orientation(global.particleA,0,0,0,0,0);
part_type_life(global.particleA,30,60);

global.particleB = part_type_create();
part_type_shape(global.particleB,pt_shape_pixel);
part_type_size(global.particleB,4,4,0,0);
part_type_color1(global.particleB,c_white);
part_type_alpha2(global.particleB,1,0);
part_type_speed(global.particleB,0,0.2,0,0);
part_type_direction(global.particleB,0,360,0,0);
part_type_orientation(global.particleB,0,0,0,0,0);
part_type_life(global.particleB,30,60);

global.itemSelection = 0;
global.batteryCount = 0;
global.resistorCount = 0;
global.capacitorCount = 0;
global.inductorCount = 0;

global.batteryUnlocked = true;
global.resistorUnlocked = false;
global.capacitorUnlocked = false;
global.inductorUnlocked = false;

global.playerEnergy = 0;

global.cameraShake = 0;

step = 0;

global.gameRunning = true;

global.messages = [];

global.fabricationCap = 5;

global.gameOver = false;
global.gameWin = false;

audio_play_sound(mus_main,0,1)