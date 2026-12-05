//available = variable_global_get(treeNum)
if SpriteChoose = 1
{
	sprite_index = spr_Tree1D
	InteractTreeApply(spr_Tree1D, spr_Tree1M, spr_Tree1N);
}
else if SpriteChoose = 2
{
	sprite_index = spr_Tree2D
	InteractTreeApply(spr_Tree2D, spr_Tree2M, spr_Tree2N);
}
else
{
	sprite_index = spr_Tree3D
	InteractTreeApply(spr_Tree3D, spr_Tree3M, spr_Tree3N);
}