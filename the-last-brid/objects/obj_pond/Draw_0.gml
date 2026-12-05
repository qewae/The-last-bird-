// The approved native foreground already includes the complete pond and bank.
// Keep this legacy instance for compatibility, without drawing a second pond.
if (room == Forest && ForestWindActive() && instance_exists(obj_BackGroundMovement)
    && instance_exists(obj_forest) && obj_forest.visible) exit;
draw_self();
