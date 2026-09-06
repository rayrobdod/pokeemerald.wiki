Most branches are based on the merge-base between pret/master and an expansion tag.
Especially if the expansion doesn't really touch the stuff that a branch modifies.

Those branches should merge relatively cleanly into either a pret-based project or an expansion-based project.

## Tools

### [compress_frit](https://github.com/pret/pokeemerald/compare/master...rayrobdod:pokeemerald:compress_frit)

Many tilemaps consist of one or two tiles used many times and many tiles used once.
In addition, automatically generated tileset/tilemap pairs,
such as those made by "Tilemap Studio"'s `Image to Tiles` tool or by "SuperFamiconV",
order tiles in order of first use.
In its purest form, this results in a tilemap whose sequence consists of
a counting sequence alternating with a constant sequence.
A delta-and-sliding-window compression is good at compressing a counting sequence part
and is good at compressing a constant sequence part,
but is bad at compressing the transition since the delta at each transition will be a different number.

This branch implements a lossless compressed data format
which is tuned to the types of tilemaps described above.

### [diff_filter](https://github.com/pret/pokeemerald/compare/master...rayrobdod:pokeemerald:diff_filter)

Enables the `Diff8bitUnFilterWram`, `Diff8bitUnFilterVram` and `Diff16bitUnFilter` syscalls,
and implements filtering and unfiltering to and from the formats used by these syscalls in `gbagfx`.

Tilemaps especially tend to compress better after a delta filter.
As an arbitrary example: `graphics/intro/scene_1/bg0_map.bin.lz` is 948 bytes, while `graphics/intro/scene_1/bg0_map.bin.diff16.lz` is 416 bytes.

## Refactorings

### [battle_transition](https://github.com/pret/pokeemerald/compare/master...rayrobdod:pokeemerald:battle_transition/base)

a refactoring that allows [branches that add battle transitions](#battle-transitions) to merge cleanly with eachother.
It does not itself add any functionality - to the point that it is still `pokeemerald.gba: OK`.
Each of the individual battle transition branches incorporate this branch, so this does not have to be merged separately.

Expansion did perform a light touch on battle transitions in combining the base mugshot transitions;
the branch `battle_transition/base-expansion` resolves the conflict.
If you're working on expansion, you'll want to merge `battle_transition/base-expansion` branch before the branches that add a transition
so that you don't have to deal with that conflict.

## Features:

### Battle transitions

If you're working on expansion, you'll want to merge `battle_transition/base-expansion` branch before these branches
so that you don't have to deal with the conflict between my refactor that allows these branches to merge cleanly
and expansion's refactor that merges the mugshot transitions.

Changing `battle_setup.c` to use these new transitions is left to the user

| branch / constant | image | description |
| --- | --- | --- |
| [battle_transition/tpp_host](https://github.com/rayrobdod/pokeemerald/compare/battle_transition/base...battle_transition/tpp_host) <br/> B_TRANSITION_TPP_HOST | ![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/battle_transition/tpphost.gif) | \[bg0\] <br/> mimics the transition used to mark host battles in Twitch Plays Pokémon's gen 1 and 2 hacks. |
| [battle_transition/swords_justice](https://github.com/rayrobdod/pokeemerald/compare/battle_transition/base...battle_transition/swords_justice) <br/> B_TRANSITION_SWORDS_OF_JUSTICE | ![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/battle_transition/swords_justice.gif) | \[bg0\] <br/> mimics the first half of the transition used by the swords of justice in Black and White. The screen-glass shattering half may be added later. |
| [battle_transition/vertical_folds](https://github.com/rayrobdod/pokeemerald/compare/battle_transition/base...battle_transition/vertical_folds) <br/> B_TRANSITION_VERTICAL_FOLDS | ![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/battle_transition/vertical_folds.gif) | |
| [battle_transition/vertical_folds](https://github.com/rayrobdod/pokeemerald/compare/battle_transition/base...battle_transition/vertical_folds) <br/> B_TRANSITION_VERTICAL_FOLDS_CENTERED | ![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/battle_transition/vertical_folds_centered.gif) | The above pivots around the top edge of each row; this one pivots around the middle of each row |
| [battle_transition/horizontal_folds](https://github.com/rayrobdod/pokeemerald/compare/battle_transition/base...battle_transition/horizontal_folds) <br/> B_TRANSITION_HORIZONTAL_FOLDS | ![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/battle_transition/horizontal_folds.gif) | \[bg0\] |
| [battle_transition/horizontal_folds](https://github.com/rayrobdod/pokeemerald/compare/battle_transition/base...battle_transition/horizontal_folds) <br/> B_TRANSITION_HORIZONTAL_FOLDS_CENTERED | ![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/battle_transition/horizontal_folds_centered.gif) | \[bg0\] |
| [battle_transition/inverse](https://github.com/rayrobdod/pokeemerald/compare/battle_transition/base...battle_transition/inverse) <br/> B_TRANSITION_INVERSE_ANGLED_WIPES | ![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/battle_transition/inverse_angled_wipes.gif) | Hue-rotates the entire palette during the intro, potentially for an inverse-battle. <br/> This branch introduces a new `sTasks_Intro` rather than a `sTasks_Main`, and so can be combined with other transitions. `B_TRANSITION_INVERSE_ANGLED_WIPES` is showing the inverse intro combined with the `B_TRANSITION_ANGLED_WIPES` main. |
| [battle_transition/speed_lines](https://github.com/rayrobdod/pokeemerald/compare/battle_transition/base...battle_transition/speed_lines) <br/> B_TRANSITION_SPEED_LINES | ![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/battle_transition/speed_lines.gif) | \[bg0\] <br/> inspired by the Pokémon Mystery Dungeon: Explorers boss battle transition |
| [battle_transition/regis_oras](https://github.com/rayrobdod/pokeemerald/compare/battle_transition/base...battle_transition/regis_oras) <br/> B_TRANSITION_REGIROCK_ORAS | ![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/battle_transition/regirock_oras.gif) | \[bg0\] \[bldcnt\] <br/> mimics the Regirock ORAS transition. |
| [battle_transition/regis_oras](https://github.com/rayrobdod/pokeemerald/compare/battle_transition/base...battle_transition/regis_oras) <br/> B_TRANSITION_REGICE_ORAS | ![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/battle_transition/regice_oras.gif) | \[bg0\] \[bldcnt\] <br/> mimics the Regice ORAS transition. |
| [battle_transition/regis_oras](https://github.com/rayrobdod/pokeemerald/compare/battle_transition/base...battle_transition/regis_oras) <br/> B_TRANSITION_REGISTEEL_ORAS | ![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/battle_transition/registeel_oras.gif) | \[bg0\] \[bldcnt\] <br/> mimics the Registeel ORAS transition. |
| [battle_transition/regis_oras](https://github.com/rayrobdod/pokeemerald/compare/battle_transition/base...battle_transition/regis_oras) <br/> B_TRANSITION_REGIELEKI_ORAS | ![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/battle_transition/regieleki_oras.gif) | \[bg0\] \[bldcnt\] <br/> mimics the Regis ORAS transition. |
| [battle_transition/regis_oras](https://github.com/rayrobdod/pokeemerald/compare/battle_transition/base...battle_transition/regis_oras) <br/> B_TRANSITION_REGIDRAGO_ORAS | ![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/battle_transition/regidrago_oras.gif) | \[bg0\] \[bldcnt\] <br/> mimics the Regis ORAS transition. |
| [battle_transition/triangle_tesselation](https://github.com/rayrobdod/pokeemerald/compare/battle_transition/base...battle_transition/triangle_tesselation) <br/> B_TRANSITION_TRIANGLE_TESSELLATION_CENTERED | ![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/battle_transition/triangle_tesselation_centered.gif) | \[bldcnt\] |
| [battle_transition/triangle_tesselation](https://github.com/rayrobdod/pokeemerald/compare/battle_transition/base...battle_transition/triangle_tesselation) <br/> B_TRANSITION_TRIANGLE_TESSELLATION_ZAROYALE | ![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/battle_transition/triangle_tesselation_zaroyale.gif) | \[bldcnt\] <br/> Mimics the first part of Legends ZA's promotion match transition |
| [battle_transition/double_clock_wipe_pokeball](https://github.com/rayrobdod/pokeemerald/compare/battle_transition/base...battle_transition/double_clock_wipe_pokeball) <br/> B_TRANSITION_DOUBLE_CLOCK_WIPE_POKEBALL | ![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/battle_transition/double_clock_wipe_pokeball.gif) | |
| [battle_transition/water_dpp](https://github.com/rayrobdod/pokeemerald/compare/battle_transition/base...battle_transition/water_dpp) <br/> B_TRANSITION_WATER_DPP | ![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/battle_transition/water_dpp.gif) | mimics the water wild battle transition from DPP. |
| [battle_transition/airbrush_tile](https://github.com/rayrobdod/pokeemerald/compare/battle_transition/base...battle_transition/airbrush_tile) <br/> B_TRANSITION_AIRBRUSH_TILE | ![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/battle_transition/airbrush_tile.gif) | \[bg0\] <br/> mimics a wild battle transition from GSC. |
| [battle_transition/galar_gym](https://github.com/rayrobdod/pokeemerald/compare/battle_transition/base...battle_transition/galar_gym) <br/> B_TRANSITION_GALAR_GYM_GRASS | ![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/battle_transition/galar_gym_grass.gif) | \[bg0\] <br/> mimics the entering-a-gym transition from SwSh |
| [battle_transition/galar_gym](https://github.com/rayrobdod/pokeemerald/compare/battle_transition/base...battle_transition/galar_gym) <br/> B_TRANSITION_GALAR_GYM_WATER | ![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/battle_transition/galar_gym_water.gif) | \[bg0\] <br/> mimics the entering-a-gym transition from SwSh |
| [battle_transition/galar_gym](https://github.com/rayrobdod/pokeemerald/compare/battle_transition/base...battle_transition/galar_gym) <br/> B_TRANSITION_GALAR_GYM_ROCK | ![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/battle_transition/galar_gym_rock.gif) | \[bg0\] <br/> mimics the entering-a-gym transition from SwSh |
| [battle_transition/pokeball_grow_split](https://github.com/rayrobdod/pokeemerald/compare/battle_transition/base...battle_transition/pokeball_grow_split) <br/> B_TRANSITION_POKEBALL_GROW_SPLIT | ![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/battle_transition/pokeball_grow_split.gif) | \[bg0\] <br/> mimics a normal trainer battle transition from DPP |

* \[bg0\] - Uses BG0. May abruptly overwrite textboxes or other UI. The intro task `Task_IntroWithClearBg0` from `battle_transition/refactored_intro` clears BG0 during a solid-gray frame of the flashes, which may be less jarring.
* \[bldcnt\] - Uses hardware blends. Will interfere with expansion's overworld shadows.

### [town map](https://github.com/pret/pokeemerald/compare/master...rayrobdod:pokeemerald:town_map)

Implements a field effect for the Town Map item that displays the region map.

### [nameplate_and_mugshot](https://github.com/pret/pokeemerald/compare/master...rayrobdod:pokeemerald:nameplate_and_mugshot)

A nameplate and mugshot system

### [tri_attack_multistrike](https://github.com/rh-hideout/pokeemerald-expansion/compare/master...rayrobdod:pokeemerald:tri_attack_multistrike)

Converts Tri Attack into a multi-strike move,
in which the first strike is fire type and can burn, the second strike is ice type and can freeze, and the third strike is electric type and can paralyze.

> [!NOTE]
> this branch is based on expansion.

### [shared_region_map](https://github.com/pret/pokeemerald/compare/master...rayrobdod:pokeemerald:shared_region_map)

Generate both the Pokédex region map and the Pokénav region map from the same image.
Uses [SuperFamiconv](https://github.com/Optiroc/SuperFamiconv), and assumes it is installed on the path

> [!NOTE]
> There was a prior version of this branch that used a reinvented tile converter.
> The current version will not merge cleanly with that version.
> I figured that a merge conflict would be better than the `image2tiles` tool disappearing during a pull

### [technique_manual](https://github.com/rh-hideout/pokeemerald-expansion/compare/master...rayrobdod:pokeemerald:technique_manual)

A system where each teachable move has a set of associated research tasks, and completing a move's research tasks allows the player to teach the move to compatible Pokémon

This is largely inspired by and an attempt to implement the first half of
[*Pokemaniacal*'s "If I Were In Charge: Teach Pokémon to understand the power that’s inside"](https://pokemaniacal.com/2013/07/02/if-i-were-in-charge-teach-pokemon-to-understand/)

https://github.com/user-attachments/assets/924e5cb7-7d42-4ac4-a401-186baad632a1
<!-- https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/technique_manual.mp4 -->

> [!NOTE]
> Since expansion does completely rewrite how to check whether a move is tutorable, this branch is based on expansion.

### [dynamic_decorations](https://github.com/pret/pokeemerald/compare/master...rayrobdod:pokeemerald:dynamic_decorations)

Builds secret base decoration tilesets and metatiles dynamically

BG decorations (i.e. not dolls or cushions) are changed to no longer be represented as
a list of metatile ids into a static `secret_base` primary tileset.
Instead, a decoration is represented as a independent tileset and a metatile list;
when in a secret base, the tilesets and metatiles of the decorations active in the current secret base
will be combined to form the tileset and metatiles of the secret base.

This change means that the variety of decorations and how those decorations can be placed
is no longer limited by tiles per tileset and metatiles per tileset.
The tradeoff is that the number of decorations active at once is limited by those factors instead -
however the vanilla 16 decoration limit still comfortably fits in a tileset.

Also has a [supplemental branch containing new decorations](https://github.com/rayrobdod/pokeemerald/compare/dynamic_decorations...rayrobdod:pokeemerald:dynamic_decorations-newdecor)
and an [expansion conflict resolving branch](https://github.com/rh-hideout/pokeemerald-expansion/compare/master...rayrobdod:pokeemerald:dynamic_decorations-expansion)

![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/dynamic_decorations.png)

https://github.com/user-attachments/assets/c48ef65b-78ff-469d-98cb-f19bc380f819
<!-- https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/dynamic_decorations_bedroom.mp4 -->
