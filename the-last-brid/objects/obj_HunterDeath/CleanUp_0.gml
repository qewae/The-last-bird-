HunterDeathRestoreCamera();
global.hunter_death_active = false;
if (instance_exists(bird) && !global.hunter_respawn_pending) bird.visible = true;
