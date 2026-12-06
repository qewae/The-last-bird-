death = (deadDay != noone && global.day >= deadDay);
if (death)
{
    AnimalTimeLight(spr_BlackBear_Dead, spr_BlackBear_Dead_M, spr_BlackBear_Dead_N);
    image_index = 0;
    image_speed = 0;
}
else
{
    AnimalTimeLight(spr_BlackBear_Idle, spr_BlackBear_Idle_M, spr_BlackBear_Idle_N);
    image_speed = 0.6;
}
