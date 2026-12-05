
x1 = 2000
y1 = 1500
x2 = x + 2000
y2 = y + 1500
playCD = true
death = false
//自定义
target_sound = snd_Racoon
target_path = noone
snd_Time = noone
deadDay = noone
// This instance uses explicit per-state D/M/N assignments.
ai_lighting_managed = true;
leftSpritD = spr_racoonWalk_Left;
leftSpriteM = spr_racoonWalk_Left_M;
LeftSpriteN = spr_racoonWalk_Left_N;
RightSpriteD = spr_racoonWalk_Right;
RightSpriteM = spr_racoonWalk_Right_M;
RightSpriteN = spr_racoonWalk_Right_N;
DleftSpritD = spr_DRacoon;
DleftSpriteM = spr_DRacoon_M;
DLeftSpriteN = spr_DRacoon_N;
DRightSpriteD = spr_DRacoon;
DRightSpriteM = spr_DRacoon_M;
DRightSpriteN = spr_DRacoon_N;
if (object_index == obj_racoon_Walk_Parent || object_index == obj_racoon_Walk2)
    RaccoonVoiceInit();
