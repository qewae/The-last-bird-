death = (deadDay != noone && global.day >= deadDay);
// Update lighting after the existing animal behavior, including stationary corpses.
if (death)
    AnimalTimeLight(DDSprite, DMSprite, DNSprite);
else
    AnimalTimeLight(ADSprite, AMSprite, ANSprite);
