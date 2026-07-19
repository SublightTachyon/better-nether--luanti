betternether = rawget(_G, "betternether") or {}
betternether.modname = minetest.get_current_modname()
betternether.modpath = minetest.get_modpath(betternether.modname)

local function sound_defaults(kind)
    if minetest.get_modpath("default") and default then
        local fn = default["node_sound_" .. kind .. "_defaults"]
        if type(fn) == "function" then
            return fn()
        end
    end
    return {}
end

betternether.sounds = {
    stone = sound_defaults("stone"),
    wood = sound_defaults("wood"),
    glass = sound_defaults("glass"),
    leaves = sound_defaults("leaves"),
}

function betternether.node_exists(name)
    return minetest.registered_nodes[name] ~= nil
end

function betternether.item_exists(name)
    return minetest.registered_items[name] ~= nil
end

dofile(betternether.modpath .. "/nodes.lua")
dofile(betternether.modpath .. "/items.lua")
dofile(betternether.modpath .. "/crafts.lua")
dofile(betternether.modpath .. "/mapgen.lua")
