var _dt = min(0.05, delta_time / 1000000);
flash_time = max(0, flash_time - _dt);
HunterTick(_dt);
