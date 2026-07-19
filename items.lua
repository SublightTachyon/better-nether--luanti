local S = minetest.get_translator(minetest.get_current_modname())

local function register_food(name, description, image, hp)
    minetest.register_craftitem("betternether:" .. name, {
        description = S(description),
        inventory_image = image,
        on_use = minetest.item_eat(hp),
    })
end

local function register_plain(name, description, image)
    minetest.register_craftitem("betternether:" .. name, {
        description = S(description),
        inventory_image = image,
    })
end

local toolcaps = {
    sword = { full_punch_interval = 0.8, max_drop_level = 1, groupcaps = { fleshy = { times = { [1] = 2.2, [2] = 0.9, [3] = 0.4 }, uses = 35, maxlevel = 2 } }, damage_groups = { fleshy = 7 } },
    pickaxe = { full_punch_interval = 1.0, max_drop_level = 2, groupcaps = { cracky = { times = { [1] = 3.0, [2] = 1.4, [3] = 0.7 }, uses = 35, maxlevel = 2 } }, damage_groups = { fleshy = 4 } },
    axe = { full_punch_interval = 1.0, max_drop_level = 1, groupcaps = { choppy = { times = { [1] = 2.8, [2] = 1.2, [3] = 0.6 }, uses = 35, maxlevel = 2 } }, damage_groups = { fleshy = 5 } },
    shovel = { full_punch_interval = 1.0, max_drop_level = 1, groupcaps = { crumbly = { times = { [1] = 1.5, [2] = 0.8, [3] = 0.4 }, uses = 35, maxlevel = 2 } }, damage_groups = { fleshy = 3 } },
}

local tools = {
    { "cincinnasite_axe", "Cincinnasite Axe", "betternether_cincinnasite_axe.png", kind = "axe" },
    { "cincinnasite_pickaxe", "Cincinnasite Pickaxe", "betternether_cincinnasite_pickaxe.png", kind = "pickaxe" },
    { "cincinnasite_shovel", "Cincinnasite Shovel", "betternether_cincinnasite_shovel.png", kind = "shovel" },
    { "cincinnasite_sword", "Cincinnasite Sword", "betternether_cincinnasite_sword.png", kind = "sword" },
    { "nether_ruby_axe", "Nether Ruby Axe", "betternether_nether_ruby_axe.png", kind = "axe" },
    { "nether_ruby_pickaxe", "Nether Ruby Pickaxe", "betternether_nether_ruby_pickaxe.png", kind = "pickaxe" },
    { "nether_ruby_shovel", "Nether Ruby Shovel", "betternether_nether_ruby_shovel.png", kind = "shovel" },
    { "nether_ruby_sword", "Nether Ruby Sword", "betternether_nether_ruby_sword.png", kind = "sword" },
}

for _, item in ipairs(tools) do
    minetest.register_tool("betternether:" .. item[1], {
        description = S(item[2]),
        inventory_image = item[3],
        tool_capabilities = toolcaps[item.kind],
    })
end

local craftitems = {
    { "agave_medicine", "Agave Medicine", "betternether_agave_medicine.png", hp = 0 },
    { "anchor_tree_boat", "Anchor Tree Boat", "betternether_anchor_tree_boat.png", hp = 0 },
    { "anchor_tree_chest_boat", "Anchor Tree Boat with Chest", "betternether_anchor_tree_chest_boat.png", hp = 0 },
    { "cincinnasite", "Cincinnasite", "betternether_cincinnasite.png", hp = 0 },
    { "cincinnasite_axe_diamond", "Cincinnasite-Diamond Axe", "betternether_cincinnasite_axe_diamond.png", hp = 0 },
    { "cincinnasite_boots", "Cincinnasite Boots", "betternether_cincinnasite_boots.png", hp = 0 },
    { "cincinnasite_chestplate", "Cincinnasite Chestplate", "betternether_cincinnasite_chestplate.png", hp = 0 },
    { "cincinnasite_excavator", "Cincinnasite Excavator", "betternether_cincinnasite_excavator.png", hp = 0 },
    { "cincinnasite_excavator_diamond", "Cincinnasite-Diamond Excavator", "betternether_cincinnasite_excavator_diamond.png", hp = 0 },
    { "cincinnasite_hammer", "Cincinnasite Hammer", "betternether_cincinnasite_hammer.png", hp = 0 },
    { "cincinnasite_hammer_diamond", "Cincinnasite-Diamond Hammer", "betternether_cincinnasite_hammer_diamond.png", hp = 0 },
    { "cincinnasite_helmet", "Cincinnasite Helmet", "betternether_cincinnasite_helmet.png", hp = 0 },
    { "cincinnasite_hoe", "Cincinnasite Hoe", "betternether_cincinnasite_hoe.png", hp = 0 },
    { "cincinnasite_hoe_diamond", "Cincinnasite-Diamond Hoe", "betternether_cincinnasite_hoe_diamond.png", hp = 0 },
    { "cincinnasite_ingot", "Cincinnasite Ingot", "betternether_cincinnasite_ingot.png", hp = 0 },
    { "cincinnasite_leggings", "Cincinnasite Leggings", "betternether_cincinnasite_leggings.png", hp = 0 },
    { "cincinnasite_pickaxe_diamond", "Cincinnasite-Diamond Pickaxe", "betternether_cincinnasite_pickaxe_diamond.png", hp = 0 },
    { "cincinnasite_shears", "Cincinnasite Shears", "betternether_cincinnasite_shears.png", hp = 0 },
    { "cincinnasite_shovel_diamond", "Cincinnasite-Diamond Shovel", "betternether_cincinnasite_shovel_diamond.png", hp = 0 },
    { "cincinnasite_sword_diamond", "Cincinnasite-Diamond Sword", "betternether_cincinnasite_sword_diamond.png", hp = 0 },
    { "crimson_boat", "Crimson Boat", "betternether_crimson_boat.png", hp = 0 },
    { "crimson_chest_boat", "Crimson Boat with Chest", "betternether_crimson_chest_boat.png", hp = 0 },
    { "glowstone_pile", "Glowstone Pile", "betternether_glowstone_pile.png", hp = 0 },
    { "herbal_medicine", "Herbal Medicine", "betternether_herbal_medicine.png", hp = 0 },
    { "lapis_pile", "Lapis Pile", "betternether_lapis_pile.png", hp = 0 },
    { "mushroom_fir_boat", "Mushroom Fir Boat", "betternether_mushroom_fir_boat.png", hp = 0 },
    { "mushroom_fir_chest_boat", "Mushroom Fir Boat with Chest", "betternether_mushroom_fir_chest_boat.png", hp = 0 },
    { "nether_mushroom_boat", "Mushroom Boat", "betternether_nether_mushroom_boat.png", hp = 0 },
    { "nether_mushroom_chest_boat", "Mushroom Boat with Chest", "betternether_nether_mushroom_chest_boat.png", hp = 0 },
    { "nether_reed_boat", "Nether Reed Boat", "betternether_nether_reed_boat.png", hp = 0 },
    { "nether_reed_chest_boat", "Nether Reed Boat with Chest", "betternether_nether_reed_chest_boat.png", hp = 0 },
    { "nether_ruby", "Nether Ruby", "betternether_nether_ruby.png", hp = 0 },
    { "nether_ruby_boots", "Nether Ruby Boots", "betternether_nether_ruby_boots.png", hp = 0 },
    { "nether_ruby_chestplate", "Nether Ruby Chestplate", "betternether_nether_ruby_chestplate.png", hp = 0 },
    { "nether_ruby_excavator", "Ruby Excavator", "betternether_nether_ruby_excavator.png", hp = 0 },
    { "nether_ruby_hammer", "Nether Ruby Hammer", "betternether_nether_ruby_hammer.png", hp = 0 },
    { "nether_ruby_helmet", "Nether Ruby Helmet", "betternether_nether_ruby_helmet.png", hp = 0 },
    { "nether_ruby_hoe", "Nether Ruby Hoe", "betternether_nether_ruby_hoe.png", hp = 0 },
    { "nether_ruby_leggings", "Nether Ruby Leggings", "betternether_nether_ruby_leggings.png", hp = 0 },
    { "nether_sakura_boat", "Nether Sakura Boat", "betternether_nether_sakura_boat.png", hp = 0 },
    { "nether_sakura_chest_boat", "Nether Sakura Boat with Chest", "betternether_nether_sakura_chest_boat.png", hp = 0 },
    { "rubeus_boat", "Rubeus Boat", "betternether_rubeus_boat.png", hp = 0 },
    { "rubeus_chest_boat", "Rubeus Boat with Chest", "betternether_rubeus_chest_boat.png", hp = 0 },
    { "stalagnate_boat", "Stalagnate Boat", "betternether_stalagnate_boat.png", hp = 0 },
    { "stalagnate_bowl_apple", "Bowl with Black Apple", "betternether_stalagnate_bowl_apple.png", hp = 0 },
    { "stalagnate_bowl_mushroom", "Mushroom Stew", "betternether_stalagnate_bowl_mushroom.png", hp = 4 },
    { "stalagnate_bowl_wart", "Wart Soup", "betternether_stalagnate_bowl_wart.png", hp = 4 },
    { "stalagnate_chest_boat", "Stalagnate Boat with Chest", "betternether_stalagnate_chest_boat.png", hp = 0 },
    { "warped_boat", "Warped Boat", "betternether_warped_boat.png", hp = 0 },
    { "warped_chest_boat", "Warped Boat with Chest", "betternether_warped_chest_boat.png", hp = 0 },
    { "wart_boat", "Wart Boat", "betternether_wart_boat.png", hp = 0 },
    { "wart_chest_boat", "Wart Boat with Chest", "betternether_wart_chest_boat.png", hp = 0 },
    { "willow_boat", "Willow Boat", "betternether_willow_boat.png", hp = 0 },
    { "willow_chest_boat", "Willow Boat with Chest", "betternether_willow_chest_boat.png", hp = 0 },
}

for _, item in ipairs(craftitems) do
    if item.hp > 0 then
        register_food(item[1], item[2], item[3], item.hp)
    else
        register_plain(item[1], item[2], item[3])
    end
end
