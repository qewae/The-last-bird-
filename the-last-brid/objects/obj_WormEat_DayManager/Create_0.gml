//吃虫子
global.tree = noone
global.WormEaten = 0
global.WormMax = 5
global.WormSpawn = 5
global.WormSpawnVar = 4



//饥饿机制
global.Max_Hunger = 16
global.HungerCount = 0  //饥饿条小号计数
global.Hunger = 5



//虫子储存机制
global.WormCount = 0

//天数机制
global.time = 0 //时间记得从0开始
global.timeDisplay = "10:00AM"

global.DEnd = false
global.day = 1
global.TreeNum = 6
global.transition_Day = false


//给每个树单独计算是否能交互（availability)
global.t1avl = true
global.t2avl = true
global.t3avl = true
global.t4avl = true
global.t5avl = true
global.t6avl = true
//老家爆炸


global.TreeExplode = false

global.feeding_time = -1;

global.hunter_checkpoint = undefined;
global.hunter_death_active = false;
global.hunter_capture_pending = false;
global.hunter_respawn_pending = false;
global.hunter_respawn_owner = noone;
