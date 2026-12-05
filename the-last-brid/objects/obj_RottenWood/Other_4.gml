if (global.day > DestroyDay) { instance_destroy(); exit; }
available = is_string(treeNum) && variable_global_exists(treeNum) && variable_global_get(treeNum);
sprite_index = RottenWoodSprite(log_variant);
image_index = 0;
