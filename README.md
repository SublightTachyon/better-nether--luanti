# Better Nether Luanti

A Luanti content port generated from the Better Nether 7.1.5 Fabric jar.

This first port registers the available Better Nether block textures as Luanti
nodes, adds item/tool registrations, basic recipes, and optional deep-world
Nether-style ore/flora generation.

## Status

Implemented:

- 205 blocks/nodes from the original English block registry names.
- 62 craft items and tools with original item textures.
- Cincinnasite and Nether Ruby material blocks, ores, ingots/gems, and tools.
- Soft integration with Luanti games that provide `default`.
- Optional deep mapgen below y=-256, controlled by `betternether.enable_deep_mapgen`.

Not yet ported:

- Better Nether mobs and entity AI.
- Minecraft structures and biome placement rules.
- Custom model geometry, animated shader effects, and Fabric/BCLib behavior.
- Furnaces, barrels, doors, boats, armor, and other complex node interactions.

## License

The original Better Nether code is MIT licensed. Some assets are licensed under
CC BY-NC-SA 4.0; use attribution `Team BetterX`. See `LICENSE` and
`LICENSE.ASSETS`.

## Regenerating

Keep `better-nether-7.1.5.jar` in this directory and run:

```sh
python3 scripts/port_from_jar.py
```
