// noone means this animal has no scheduled death.
death = (deadDay != noone && global.day >= deadDay);
if (death)
{
    path_end();
    ReversePathSprite(DleftSpritD, DleftSpriteM, DLeftSpriteN,
                      DRightSpriteD, DRightSpriteM, DRightSpriteN);
}
else
{
    if (target_path != noone)
        ReversePath(target_path, 3);

    ReversePathSprite(leftSpritD, leftSpriteM, LeftSpriteN,
                      RightSpriteD, RightSpriteM, RightSpriteN);
}
alarm_set(1, 5);
