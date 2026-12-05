forage_pending = false;
xspd = 0
yspd = 0
//进入非森林房间隐藏自己
if room != Forest
{
	sprite_index = spr_blank
}
else
{
	sprite_index = spr_MainBird_stand
}

//出生在上个交互的树
if instance_exists(global.tree){
	x = global.tree.x
    y = global.tree.y
    if (global.tree.object_index == obj_RottenWood || object_is_ancestor(global.tree.object_index, obj_RottenWood))
    {
        var _perch = RottenWoodPerchPosition(global.tree);
        x = _perch[0]; y = _perch[1];
    } 
}

//设置婴儿鸟名字条
if global.BBirdDeath = false
{
	BabyBirdName = "BabyHunger"
}
else
{
	BabyBirdName = "Dead"
}

global.start = false
trans = false

HunterCheckpointRoomStart();
