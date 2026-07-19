local function register_craft(def)
    if def.output and minetest.registered_items[def.output:match("^[^ ]+")] then
        for _, row in ipairs(def.recipe or {}) do
            if type(row) == "string" then
                if row ~= "" and not minetest.registered_items[row] then
                    return
                end
            else
                for _, item in ipairs(row) do
                    if item ~= "" and not minetest.registered_items[item] then
                        return
                    end
                end
            end
        end
        minetest.register_craft(def)
    end
end

local wood_sets = {
    "anchor_tree",
    "mushroom_fir",
    "nether_mushroom",
    "nether_reed",
    "nether_sakura",
    "rubeus",
    "stalagnate",
    "wart",
    "willow",
}

for _, wood in ipairs(wood_sets) do
    local log = "betternether:" .. wood .. "_log"
    local planks = "betternether:" .. wood .. "_planks"
    if minetest.registered_items[log] and minetest.registered_items[planks] then
        register_craft({
            output = planks .. " 4",
            recipe = { { log } },
        })
    end
end

register_craft({
    output = "betternether:cincinnasite_block",
    recipe = {
        { "betternether:cincinnasite_ingot", "betternether:cincinnasite_ingot", "betternether:cincinnasite_ingot" },
        { "betternether:cincinnasite_ingot", "betternether:cincinnasite_ingot", "betternether:cincinnasite_ingot" },
        { "betternether:cincinnasite_ingot", "betternether:cincinnasite_ingot", "betternether:cincinnasite_ingot" },
    },
})

register_craft({
    type = "shapeless",
    output = "betternether:cincinnasite_ingot 9",
    recipe = { "betternether:cincinnasite_block" },
})

register_craft({
    output = "betternether:nether_ruby_block",
    recipe = {
        { "betternether:nether_ruby", "betternether:nether_ruby", "betternether:nether_ruby" },
        { "betternether:nether_ruby", "betternether:nether_ruby", "betternether:nether_ruby" },
        { "betternether:nether_ruby", "betternether:nether_ruby", "betternether:nether_ruby" },
    },
})

register_craft({
    type = "shapeless",
    output = "betternether:nether_ruby 9",
    recipe = { "betternether:nether_ruby_block" },
})

local stick = minetest.registered_items["default:stick"] and "default:stick"
if stick then
    local tool_materials = {
        { "cincinnasite", "betternether:cincinnasite_ingot" },
        { "nether_ruby", "betternether:nether_ruby" },
    }
    for _, material in ipairs(tool_materials) do
        local prefix, item = material[1], material[2]
        register_craft({
            output = "betternether:" .. prefix .. "_pickaxe",
            recipe = {
                { item, item, item },
                { "", stick, "" },
                { "", stick, "" },
            },
        })
        register_craft({
            output = "betternether:" .. prefix .. "_axe",
            recipe = {
                { item, item, "" },
                { item, stick, "" },
                { "", stick, "" },
            },
        })
        register_craft({
            output = "betternether:" .. prefix .. "_shovel",
            recipe = {
                { item },
                { stick },
                { stick },
            },
        })
        register_craft({
            output = "betternether:" .. prefix .. "_sword",
            recipe = {
                { item },
                { item },
                { stick },
            },
        })
    end
end
