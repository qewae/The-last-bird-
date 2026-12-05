death = (deadDay != noone && global.day >= deadDay);
if (death)
    AnimalTimeLight(DDSprite, DMSprite, DNSprite);
else
    AnimalTimeLight(ADSprite, AMSprite, ANSprite);
