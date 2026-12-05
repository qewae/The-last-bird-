target_path = Path_RaccoonGround2
snd_Time = 13
target_sound = snd_Racoon_2
deadDay = 6


show_debug_message(asset_get_index(target_sound))  // Should return a number > -1
show_debug_message(target_sound)  // Should show the sound index

// Per-instance lighting sprites; override these for another animal/state.
leftSpritD = spr_RaccoonSilver_Left;
leftSpriteM = spr_RaccoonSilver_Left_M;
LeftSpriteN = spr_RaccoonSilver_Left_N;
RightSpriteD = spr_RaccoonSilver_Right;
RightSpriteM = spr_RaccoonSilver_Right_M;
RightSpriteN = spr_RaccoonSilver_Right_N;
DleftSpritD = spr_RaccoonSilver_Dead;
DleftSpriteM = spr_RaccoonSilver_Dead_M;
DLeftSpriteN = spr_RaccoonSilver_Dead_N;
DRightSpriteD = spr_RaccoonSilver_Dead;
DRightSpriteM = spr_RaccoonSilver_Dead_M;
DRightSpriteN = spr_RaccoonSilver_Dead_N;

// Ground plane behind independently layered foreground grass.
depth = -260;
