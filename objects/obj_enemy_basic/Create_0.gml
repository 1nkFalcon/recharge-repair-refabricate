event_inherited();

Xv = 0;
Yv = 0;

movementMode = 0;

step = 0;

path = path_add();
basepathspeed = 2;

target = instance_random(obj_system);

show_debug_message(target);