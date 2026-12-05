function RaccoonVoiceInit()
{
    raccoon_voice = -1;
    raccoon_last_call = -1;
    raccoon_call_due = current_time + irandom_range(600, 2200);
    raccoon_signature = object_index == obj_racoon ? 0
        : (object_index == obj_racoon_Walk2 ? 2 : 1);
}

function RaccoonVoiceStop()
{
    if (!variable_instance_exists(id, "raccoon_voice")) return;
    if (raccoon_voice != -1 && audio_is_playing(raccoon_voice))
        audio_stop_sound(raccoon_voice);
    raccoon_voice = -1;
}

function RaccoonVoiceUpdate()
{
    static _calls = [snd_Raccoon_Chatter_A, snd_Raccoon_Chatter_B, snd_Raccoon_Chatter_C];
    if (!variable_instance_exists(id, "raccoon_voice")) RaccoonVoiceInit();
    var _near = !death && room == Forest
        && collision_rectangle(x - x1, y - 1500, x2, y2, obj_MainBird, false, true);
    if (!_near)
    {
        RaccoonVoiceStop();
        raccoon_call_due = max(raccoon_call_due, current_time + 800);
        return;
    }
    if (current_time < raccoon_call_due) return;
    if (raccoon_voice != -1 && audio_is_playing(raccoon_voice)) return;

    var _index = raccoon_signature;
    if (raccoon_last_call != -1)
        _index = (raccoon_last_call + 1 + irandom(1)) mod array_length(_calls);
    raccoon_voice = audio_play_sound(_calls[_index], 0, false);
    audio_sound_gain(raccoon_voice, 0.55, 0);
    raccoon_last_call = _index;
    raccoon_call_due = current_time + irandom_range(11000, 16000);
}

function RaccoonVarietyStep(_walking)
{
    death = deadDay != noone && global.day >= deadDay;
    RaccoonVoiceUpdate();
    if (_walking)
    {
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
        if (object_index == obj_racoon_Walk2)
        {
            if (death) mask_index = spr_DRacoon;
            else if (direction > 90 && direction < 270) mask_index = spr_racoonWalk_Left;
            else mask_index = spr_racoonWalk_Right;
        }
    }
    else
    {
        if (death) AnimalTimeLight(DDSprite, DMSprite, DNSprite);
        else AnimalTimeLight(ADSprite, AMSprite, ANSprite);
    }
}
