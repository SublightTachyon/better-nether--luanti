local root = arg[1] or "."

minetest = {
    registered_nodes = {
        ["default:stone"] = {},
        ["default:desert_stone"] = {},
        ["default:stick"] = {},
    },
    registered_items = {
        ["default:stone"] = {},
        ["default:desert_stone"] = {},
        ["default:stick"] = {},
    },
    settings = {
        get_bool = function(_, _, default)
            return default
        end,
    },
}

function minetest.get_current_modname()
    return "betternether"
end

function minetest.get_modpath(name)
    if name == "betternether" then
        return root
    end
    return nil
end

function minetest.get_translator()
    return function(text)
        return text
    end
end

function minetest.register_node(name, def)
    assert(type(def.description) == "string", name)
    assert(type(def.tiles) == "table", name)
    minetest.registered_nodes[name] = def
    minetest.registered_items[name] = def
end

function minetest.register_tool(name, def)
    assert(type(def.description) == "string", name)
    minetest.registered_items[name] = def
end

function minetest.register_craftitem(name, def)
    assert(type(def.description) == "string", name)
    minetest.registered_items[name] = def
end

function minetest.register_craft(def)
    assert(type(def.output) == "string")
end

function minetest.register_ore(def)
    assert(type(def.ore) == "string")
end

function minetest.register_decoration(def)
    assert(type(def.decoration) == "string")
end

function minetest.item_eat()
    return function() end
end

dofile(root .. "/init.lua")

local node_count = 0
for _ in pairs(minetest.registered_nodes) do
    node_count = node_count + 1
end

local item_count = 0
for _ in pairs(minetest.registered_items) do
    item_count = item_count + 1
end

print(("loaded %d nodes and %d items"):format(node_count, item_count))
