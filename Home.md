Currently, these branches are based on pret pokeemerald,
but the [rhh-expansion](https://github.com/rh-hideout/pokeemerald-expansion) doesn't really touch this stuff,
so these should merge cleanly into an expansion-based project

## Individual Features:

### Battle transitions

[battle_transition/base](https://github.com/rayrobdod/pokeemerald/tree/battle_transition/base) is a refactoring
that allows the other `battle_transition` branches to merge cleanly with eachother.

The other battle_transition branches add transitions. Changing `battle_setup.c` to use these new transitions is left to the user

| branch / constant | image | description |
| --- | --- | --- |
| [battle_transition/tpp_host](https://github.com/rayrobdod/pokeemerald/tree/battle_transition/tpp_host) <br/> B_TRANSITION_TPP_HOST | ![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/battle_transition/tpphost.gif) | mimics the transition used to mark host battles in Twitch Plays Pokémon's gen 1 and 2 hacks. |
| [battle_transition/swords_justice](https://github.com/rayrobdod/pokeemerald/tree/battle_transition/swords_justice) <br/> B_TRANSITION_SWORDS_OF_JUSTICE | ![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/battle_transition/swords_justice.gif) | mimics the first half of the transition used by the swords of justice in Black and White. The screen-glass shattering half may be added later. |
| [battle_transition/vertical_folds](https://github.com/rayrobdod/pokeemerald/tree/battle_transition/vertical_folds) <br/> B_TRANSITION_VERTICAL_FOLDS | ![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/battle_transition/vertical_folds.gif) | |
| [battle_transition/vertical_folds](https://github.com/rayrobdod/pokeemerald/tree/battle_transition/vertical_folds) <br/> B_TRANSITION_VERTICAL_FOLDS_CENTERED | ![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/battle_transition/vertical_folds_centered.gif) | The above pivots around the top edge of each row; this one pivots around the middle of each row |


### [image2tiles](https://github.com/rayrobdod/pokeemerald/tree/image2tiles) and [shared_region_map](https://github.com/rayrobdod/pokeemerald/tree/shared_region_map)

- image2tiles adds a same-named tool that converts an image into a tilemap and tileset
- image2tiles converts the pokenav region map to a plain file, and uses the tool to generate a tilemap and tileset.
  This branch is compare-OK
- shared_region_map, in addition to the above, also generates the pokedex region map's tilemap and tileset from this same file.
  This branch is NOT compare-OK

### [easy_chat](https://github.com/rayrobdod/pokeemerald/tree/easy_chat)

- Work in Progress
- The goal is to make the alphabetic sorting of easy_chat words automatic
  - as of d68e21d651edbb0df05df2d73367fc5233059831, can sort the words lists in a particular category,
    but not the referenced categories (i.e. pokemon and moves),
    and this can't really handle the by-letter lists until the reference-categories are handled
- want to keep this compare-OK
