// Animal Lighting: run after normal Step chooses movement/idle/death sprites.
// Match the Forest's existing D (0-2), M (3-4), and N (5-6) phases.
var _animal_lighting_phase = 0;
if (room == Forest && variable_global_exists("time"))
{
    if (global.time >= 3 && global.time <= 4)
        _animal_lighting_phase = 1;
    else if (global.time >= 5 && global.time <= 6)
        _animal_lighting_phase = 2;
}

// Unmapped sprites are returned unchanged. Menu/UI rooms retain original lighting.
with (all)
{
    // AI parents own their state/direction/lighting; retain the legacy mapper for other actors.
    if (!variable_instance_exists(id, "ai_lighting_managed")
        && !variable_instance_exists(id, "local_lighting_managed"))
        AnimalLightingApply(_animal_lighting_phase);
}

// Forest world props follow the same phase without changing their lifecycle.
if (room == Forest)
{
    with (all) ForestSceneryLightingApply(_animal_lighting_phase);
    // This visible panorama previously updated only on Room Start.
    with (obj_forest) MidFrontBackApply();
}

HunterCheckpointEndStep();
