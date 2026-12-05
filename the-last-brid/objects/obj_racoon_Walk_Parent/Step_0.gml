if (object_index == obj_racoon_Walk_Parent || object_index == obj_racoon_Walk2)
{
    RaccoonVarietyStep(true);
    exit;
}
death = (deadDay != noone && global.day >= deadDay);

if death == false
{
	
	if collision_rectangle(x - x1,y - 1500 ,x2,y2,obj_MainBird, false, true) and playCD == false
	{
	audio_play_sound(target_sound,0,false)
	alarm_set(0,30* snd_Time)
	playCD = true
	}
	else if !collision_rectangle(x - x1,y - 1500 ,x2,y2,obj_MainBird, false, true)
	{
	audio_pause_sound(target_sound)
	playCD = false
	}
	
	//Change Sprite of Animal
	ReversePathSprite(leftSpritD, leftSpriteM, LeftSpriteN, RightSpriteD, RightSpriteM, RightSpriteN)
}
else
{
    path_end();
    ReversePathSprite(DleftSpritD, DleftSpriteM, DLeftSpriteN,
                      DRightSpriteD, DRightSpriteM, DRightSpriteN);
}
