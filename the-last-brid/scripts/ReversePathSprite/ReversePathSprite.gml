function ReversePathSprite(LeftSpriteD, LeftSpriteM, LeftSpriteN, RightSpriteD, RightSpriteM, RightSpriteN)
{
    if (direction > 90 && direction < 270)
        return AnimalTimeLight(LeftSpriteD, LeftSpriteM, LeftSpriteN);

    return AnimalTimeLight(RightSpriteD, RightSpriteM, RightSpriteN);
}
