var _targetcamerax = x-1366/2;
var _targetcameray = y-768/2;

camera_set_view_pos(view_camera[0],_targetcamerax,_targetcameray);

Xv = 0;
Yv = 0;

movespeed = 1;
decceleration = 0.9;

dashDuration = 20;
dashSpeed = 12;
dashCooldown = 0;

firingCooldown = 0;

controlRotation = 0;