function MidGroundTrans(smallDay, bigDay, smallTime, bigTime, Sprite, Background)
{
	
	if global.day >=smallDay and global.day <= bigDay
	{
		if global.time >= smallTime and global.time <= bigTime
		{
			var BackID = layer_background_get_id(Background)
			layer_background_sprite(BackID, Sprite);
		}
	}
}