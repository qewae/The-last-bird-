function Restart(){
global.Hunger = 10
global.WormEaten = 0
global.day = 1
global.time = 0
global.feeding_time = -1
global.BBird1 = 0
global.BBirdDeath = false
global.death = false

AllTavlTrue()

global.hunter_checkpoint = undefined;
global.hunter_death_active = false;
global.hunter_capture_pending = false;
global.hunter_respawn_pending = false;
global.hunter_respawn_owner = noone;
}