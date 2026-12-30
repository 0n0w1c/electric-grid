function create_transformator_steam_engine(variant, tier)
    local name                          = "eg-steam-engine-" .. variant .. "-" .. tier
    local rating                        = constants.EG_TRANSFORMATORS[tier].rating

    local steam_engine_selection_box_ne = { { -0.5, -0.5 }, { 1.5, 1.5 } }
    local steam_engine_selection_box_sw = { { -1.5, -1.5 }, { 0.5, 0.5 } }

    local selection_box                 = steam_engine_selection_box_ne
    if variant == "sw" then
        selection_box = steam_engine_selection_box_sw
    end

    --local selection_box = { { -0.49, -0.49 }, { 0.49, 0.49 } }
    local collision_box = { { -0.49, -0.49 }, { 0.49, 0.49 } }

    return {
        type                    = "generator",
        name                    = name,
        max_power_output        = rating,
        minimum_input_temperature = 100,
        maximum_temperature     = 165,
        fluid_usage_per_tick    = 1,
        scale_fluid_usage       = true,
        icon                    = constants.EG_ICONS .. "eg-transformator.png",
        icon_size               = 128,
        impact_category         = "metal-large",
        max_health              = constants.EG_MAX_HEALTH,
        hidden                  = false,
        hidden_in_factoriopedia = true,
        minable                 = nil,
        selectable_in_game      = false,
        alert_icon_scale        = 0,
        flags                   = constants.EG_INTERNAL_ENTITY_FLAGS,
        localised_name          = { "entity-name.eg-steam-engine" },
        localised_description   = { "entity-description.eg-steam-engine" },
        quality_indicator_scale = 0,
        collision_box           = collision_box,
        selection_box           = selection_box,
        effectivity             = constants.STEAM_ENGINE_EFFECTIVITY,

        energy_source           = {
            type = "electric",
            usage_priority = "secondary-output"
        },
        fluid_box               = {
            filter = "eg-steam-" .. tier,
            hide_connection_info = not constants.EG_DEBUG_TRANSFORMATOR,
            production_type = "input",
            volume = constants.EG_FLUID_VOLUME,
            pipe_connections = {
                {
                    connection_category = "eg-guts-category",
                    direction = defines.direction.north,
                    flow_direction = "input-output",
                    hide_connection_info = not constants.EG_DEBUG_TRANSFORMATOR,
                    position = { 0, 0 }
                },
                {
                    connection_category = "eg-guts-category",
                    direction = defines.direction.south,
                    flow_direction = "input-output",
                    hide_connection_info = not constants.EG_DEBUG_TRANSFORMATOR,
                    position = { 0, 0 }
                }
            }
        },
        working_sound           = {
            match_volume_to_activity = true,
            use_doppler_shift = true,
            sound = {
                filename = constants.EG_SOUND .. "MainsBrum50Hz.ogg",
                volume = constants.EG_TRANSFORMATOR_VOLUME
            },
        },
    }
end
