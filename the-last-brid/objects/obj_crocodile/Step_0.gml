death = (deadDay != noone && global.day >= deadDay);
if (death)
{
    path_end();
    ReversePathSprite(DleftSpritD, DleftSpriteM, DLeftSpriteN,
                      DRightSpriteD, DRightSpriteM, DRightSpriteN);
}
else
{
    ReversePathSprite(leftSpritD, leftSpriteM, LeftSpriteN,
                      RightSpriteD, RightSpriteM, RightSpriteN);
}
