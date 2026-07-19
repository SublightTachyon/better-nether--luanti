#!/usr/bin/env python3
"""Generate a Luanti Better Nether content port from the Fabric jar."""

from __future__ import annotations

import json
import re
import shutil
import zipfile
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
JAR = ROOT / "better-nether-7.1.5.jar"
TEXTURES = ROOT / "textures"

SKIP_BLOCK_SUFFIXES = (
    "_door",
    "_trapdoor",
    "_button",
    "_plate",
    "_fence",
    "_gate",
    "_wall",
    "_ladder",
    "_sign",
)
PLANT_WORDS = (
    "agave",
    "bush",
    "fern",
    "flower",
    "grass",
    "moss",
    "mushroom",
    "reed",
    "roots",
    "sapling",
    "seed",
    "spore",
    "vine",
    "wart",
)
LIGHT_WORDS = ("lantern", "glow", "lucis", "lumabus", "fire_bowl", "magma_flower")
GLASS_WORDS = ("glass",)
ORE_WORDS = ("ore",)


def lua_string(value: str) -> str:
    return json.dumps(value, ensure_ascii=False)


def titleize(identifier: str) -> str:
    return identifier.replace("_", " ").title()


def texture_name(path: str) -> str:
    return "betternether_" + Path(path).name


def copy_asset(zf: zipfile.ZipFile, src: str, dst: Path) -> None:
    dst.parent.mkdir(parents=True, exist_ok=True)
    with zf.open(src) as reader, dst.open("wb") as writer:
        shutil.copyfileobj(reader, writer)


def pick_tiles(block_id: str, block_textures: set[str]) -> list[str]:
    names = block_textures

    def tex(name: str) -> str | None:
        candidate = f"{name}.png"
        if candidate in names:
            return f"betternether_{candidate}"
        return None

    direct = tex(block_id)
    if direct:
        return [direct]

    top = tex(block_id + "_top")
    bottom = tex(block_id + "_bottom")
    side = tex(block_id + "_side")
    front = tex(block_id + "_front") or tex(block_id + "_front_off")
    if top or bottom or side or front:
        top = top or side or front or bottom
        bottom = bottom or top
        side = side or front or top
        return [top, bottom, side, side, side, front or side]

    for suffix in ("_planks", "_bricks", "_tiles", "_side", "_top", "_stem", "_leaves"):
        if block_id.endswith(suffix):
            continue

    prefix_matches = sorted(t for t in names if t.startswith(block_id + "_") and not t.endswith("_e.png"))
    if prefix_matches:
        first = "betternether_" + prefix_matches[0]
        return [first]

    item = f"{block_id}.png"
    return [f"betternether_{item}"]


def drawtype_for(block_id: str) -> str | None:
    if block_id.endswith(("_slab", "_stairs")):
        return "nodebox"
    if any(word in block_id for word in GLASS_WORDS):
        return "glasslike"
    if any(word in block_id for word in PLANT_WORDS) and not any(
        block_id.endswith(suffix) for suffix in ("_planks", "_log", "_bark", "_slab", "_stairs", "_block")
    ):
        return "plantlike"
    return None


def groups_for(block_id: str, drawtype: str | None) -> str:
    groups = {"cracky": 2}
    if any(word in block_id for word in ("planks", "log", "bark", "wood", "stem", "reed")):
        groups = {"choppy": 2, "oddly_breakable_by_hand": 1, "flammable": 2}
    if "leaves" in block_id:
        groups = {"snappy": 3, "leafdecay": 3, "flammable": 2, "leaves": 1}
    if drawtype == "plantlike":
        groups = {"snappy": 3, "flora": 1, "attached_node": 1}
    if any(word in block_id for word in GLASS_WORDS):
        groups = {"cracky": 3, "oddly_breakable_by_hand": 3}
    if any(word in block_id for word in ORE_WORDS):
        groups["ore"] = 1
    return "{ " + ", ".join(f"{key} = {value}" for key, value in groups.items()) + " }"


def light_for(block_id: str) -> int:
    if any(word in block_id for word in LIGHT_WORDS):
        return 10
    if block_id in {"nether_ruby_block", "blue_obsidian_glass"}:
        return 4
    return 0


def node_box_for(block_id: str) -> str | None:
    if block_id.endswith("_slab"):
        return '{ type = "fixed", fixed = { -0.5, -0.5, -0.5, 0.5, 0, 0.5 } }'
    if block_id.endswith("_stairs"):
        return (
            '{ type = "fixed", fixed = { '
            '{ -0.5, -0.5, -0.5, 0.5, 0, 0.5 }, '
            '{ -0.5, 0, 0, 0.5, 0.5, 0.5 } } }'
        )
    return None


def emit_nodes(blocks: list[dict]) -> str:
    lines = [
        "local S = minetest.get_translator(minetest.get_current_modname())",
        "",
        "betternether.registered_nodes = betternether.registered_nodes or {}",
        "",
        "local function register_node(def)",
        "    local node_def = {",
        "        description = S(def.description),",
        "        tiles = def.tiles,",
        "        groups = def.groups,",
        "        sounds = betternether.sounds.stone,",
        "        paramtype2 = def.paramtype2,",
        "        light_source = def.light_source or 0,",
        "    }",
        "    if def.drawtype then",
        "        node_def.drawtype = def.drawtype",
        "        node_def.paramtype = \"light\"",
        "        node_def.walkable = def.walkable",
        "        node_def.sunlight_propagates = true",
        "        node_def.use_texture_alpha = def.use_texture_alpha",
        "        node_def.selection_box = def.selection_box",
        "        node_def.node_box = def.node_box",
        "    end",
        "    if def.paramtype2 then",
        "        node_def.paramtype2 = def.paramtype2",
        "    end",
        "    minetest.register_node(\"betternether:\" .. def.name, node_def)",
        "    betternether.registered_nodes[def.name] = true",
        "end",
        "",
        "local plant_box = { type = \"fixed\", fixed = { -0.35, -0.5, -0.35, 0.35, 0.35, 0.35 } }",
        "local nodes = {",
    ]
    for block in blocks:
        drawtype = block["drawtype"]
        lines.append("    {")
        lines.append(f"        name = {lua_string(block['id'])},")
        lines.append(f"        description = {lua_string(block['name'])},")
        lines.append("        tiles = { " + ", ".join(lua_string(t) for t in block["tiles"]) + " },")
        lines.append(f"        groups = {block['groups']},")
        if drawtype:
            lines.append(f"        drawtype = {lua_string(drawtype)},")
            lines.append("        walkable = " + ("false" if drawtype == "plantlike" else "true") + ",")
            lines.append("        use_texture_alpha = \"clip\",")
            if drawtype == "plantlike":
                lines.append("        selection_box = plant_box,")
                lines.append("        node_box = plant_box,")
            elif drawtype == "nodebox" and block["node_box"]:
                lines.append(f"        node_box = {block['node_box']},")
                lines.append(f"        selection_box = {block['node_box']},")
                if block["id"].endswith("_stairs"):
                    lines.append("        paramtype2 = \"facedir\",")
        if block["light"]:
            lines.append(f"        light_source = {block['light']},")
        lines.append("    },")
    lines.extend(
        [
            "}",
            "",
            "for _, def in ipairs(nodes) do",
            "    register_node(def)",
            "end",
            "",
        ]
    )
    return "\n".join(lines)


def emit_items(items: list[dict]) -> str:
    lines = [
        "local S = minetest.get_translator(minetest.get_current_modname())",
        "",
        "local function register_food(name, description, image, hp)",
        "    minetest.register_craftitem(\"betternether:\" .. name, {",
        "        description = S(description),",
        "        inventory_image = image,",
        "        on_use = minetest.item_eat(hp),",
        "    })",
        "end",
        "",
        "local function register_plain(name, description, image)",
        "    minetest.register_craftitem(\"betternether:\" .. name, {",
        "        description = S(description),",
        "        inventory_image = image,",
        "    })",
        "end",
        "",
        "local toolcaps = {",
        "    sword = { full_punch_interval = 0.8, max_drop_level = 1, groupcaps = { fleshy = { times = { [1] = 2.2, [2] = 0.9, [3] = 0.4 }, uses = 35, maxlevel = 2 } }, damage_groups = { fleshy = 7 } },",
        "    pickaxe = { full_punch_interval = 1.0, max_drop_level = 2, groupcaps = { cracky = { times = { [1] = 3.0, [2] = 1.4, [3] = 0.7 }, uses = 35, maxlevel = 2 } }, damage_groups = { fleshy = 4 } },",
        "    axe = { full_punch_interval = 1.0, max_drop_level = 1, groupcaps = { choppy = { times = { [1] = 2.8, [2] = 1.2, [3] = 0.6 }, uses = 35, maxlevel = 2 } }, damage_groups = { fleshy = 5 } },",
        "    shovel = { full_punch_interval = 1.0, max_drop_level = 1, groupcaps = { crumbly = { times = { [1] = 1.5, [2] = 0.8, [3] = 0.4 }, uses = 35, maxlevel = 2 } }, damage_groups = { fleshy = 3 } },",
        "}",
        "",
        "local tools = {",
    ]
    for item in items:
        kind = next((kind for kind in ("sword", "pickaxe", "axe", "shovel") if item["id"].endswith("_" + kind)), None)
        if kind:
            lines.append(
                f"    {{ {lua_string(item['id'])}, {lua_string(item['name'])}, "
                f"{lua_string(item['texture'])}, kind = {lua_string(kind)} }},"
            )
    lines.extend(
        [
            "}",
            "",
            "for _, item in ipairs(tools) do",
            "    minetest.register_tool(\"betternether:\" .. item[1], {",
            "        description = S(item[2]),",
            "        inventory_image = item[3],",
            "        tool_capabilities = toolcaps[item.kind],",
            "    })",
            "end",
            "",
            "local craftitems = {",
        ]
    )
    for item in items:
        kind = next((kind for kind in ("sword", "pickaxe", "axe", "shovel") if item["id"].endswith("_" + kind)), None)
        if not kind:
            hp = 4 if item["id"] in {"black_apple", "stalagnate_bowl_mushroom", "stalagnate_bowl_wart"} else 0
            lines.append(f"    {{ {lua_string(item['id'])}, {lua_string(item['name'])}, {lua_string(item['texture'])}, hp = {hp} }},")
    lines.extend(
        [
            "}",
            "",
            "for _, item in ipairs(craftitems) do",
            "    if item.hp > 0 then",
            "        register_food(item[1], item[2], item[3], item.hp)",
            "    else",
            "        register_plain(item[1], item[2], item[3])",
            "    end",
            "end",
            "",
        ]
    )
    return "\n".join(lines)


def main() -> None:
    if not JAR.exists():
        raise SystemExit(f"Missing {JAR}")

    TEXTURES.mkdir(exist_ok=True)
    with zipfile.ZipFile(JAR) as zf:
        names = zf.namelist()
        lang = json.loads(zf.read("assets/betternether/lang/en_us.json").decode("utf-8"))

        texture_paths = [
            n
            for n in names
            if n.startswith(("assets/betternether/textures/block/", "assets/betternether/textures/item/"))
            and n.endswith(".png")
        ]
        for src in texture_paths:
            copy_asset(zf, src, TEXTURES / texture_name(src))

        for license_name in ("LICENSE", "LICENSE.ASSETS"):
            copy_asset(zf, license_name, ROOT / license_name)

    block_textures = {Path(n).name for n in texture_paths if "/textures/block/" in n}
    item_textures = {Path(n).name for n in texture_paths if "/textures/item/" in n}

    blocks = []
    for key, value in sorted(lang.items()):
        match = re.fullmatch(r"block\.betternether\.([a-z0-9_]+)", key)
        if not match:
            continue
        block_id = match.group(1)
        if block_id.startswith("potted_") or any(block_id.endswith(suffix) for suffix in SKIP_BLOCK_SUFFIXES):
            continue
        tiles = pick_tiles(block_id, block_textures)
        if any(t.removeprefix("betternether_") in block_textures or t.removeprefix("betternether_") in item_textures for t in tiles):
            drawtype = drawtype_for(block_id)
            blocks.append(
                {
                    "id": block_id,
                    "name": value,
                    "tiles": tiles,
                    "drawtype": drawtype,
                    "groups": groups_for(block_id, drawtype),
                    "light": light_for(block_id),
                    "node_box": node_box_for(block_id),
                }
            )

    items = []
    block_ids = {b["id"] for b in blocks}
    for key, value in sorted(lang.items()):
        match = re.fullmatch(r"item\.betternether\.([a-z0-9_]+)", key)
        if not match:
            continue
        item_id = match.group(1)
        texture = f"{item_id}.png"
        if item_id in block_ids or texture not in item_textures or item_id.startswith("spawn_egg"):
            continue
        items.append({"id": item_id, "name": value, "texture": "betternether_" + texture})

    (ROOT / "nodes.lua").write_text(emit_nodes(blocks), encoding="utf-8")
    (ROOT / "items.lua").write_text(emit_items(items), encoding="utf-8")
    print(f"Generated {len(blocks)} nodes and {len(items)} craft items/tools.")


if __name__ == "__main__":
    main()
