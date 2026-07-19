local enable_mapgen = minetest.settings:get_bool("betternether.enable_deep_mapgen", true)
if not enable_mapgen then
    return
end

local function registered(name)
    return minetest.registered_nodes[name] ~= nil
end

local stone_targets = {}
for _, name in ipairs({ "default:stone", "default:desert_stone", "default:sandstone", "mapgen_stone" }) do
    if registered(name) then
        stone_targets[#stone_targets + 1] = name
    end
end

local function register_ore(output, scarcity, clust_num, clust_size, y_min, y_max)
    if not registered(output) or #stone_targets == 0 then
        return
    end
    minetest.register_ore({
        ore_type = "scatter",
        ore = output,
        wherein = stone_targets,
        clust_scarcity = scarcity,
        clust_num_ores = clust_num,
        clust_size = clust_size,
        y_min = y_min,
        y_max = y_max,
    })
end

register_ore("betternether:cincinnasite_ore", 12 * 12 * 12, 6, 3, -31000, -256)
register_ore("betternether:nether_ruby_ore", 18 * 18 * 18, 4, 3, -31000, -768)
register_ore("betternether:nether_mycelium", 9 * 9 * 9, 18, 4, -31000, -384)
register_ore("betternether:netherrack_moss", 8 * 8 * 8, 16, 4, -31000, -384)

local decoration_targets = {}
for _, name in ipairs({ "default:stone", "betternether:nether_mycelium", "betternether:netherrack_moss" }) do
    if registered(name) then
        decoration_targets[#decoration_targets + 1] = name
    end
end

local decorations = {
    "agave",
    "barrel_cactus",
    "black_bush",
    "bone_mushroom",
    "feather_fern",
    "gray_mold",
    "lucis_mushroom",
    "magma_flower",
    "orange_mushroom",
    "red_mold",
    "stalagnate_seed",
    "wart_seed",
}

if #decoration_targets == 0 then
    return
end

for index, node_name in ipairs(decorations) do
    local deco = "betternether:" .. node_name
    if registered(deco) then
        minetest.register_decoration({
            deco_type = "simple",
            place_on = decoration_targets,
            sidelen = 16,
            fill_ratio = 0.0015 + (index % 4) * 0.0004,
            y_min = -31000,
            y_max = -384,
            decoration = deco,
            flags = "all_floors",
        })
    end
end
