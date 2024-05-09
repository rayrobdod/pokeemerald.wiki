Currently, these branches are based on pret pokeemerald,
but the [rhh-expansion](https://github.com/rh-hideout/pokeemerald-expansion) doesn't really touch this stuff, so these should merge cleanly into an expansion-based project

## Individual Features:

### [battle_transition/tpp_host](https://github.com/rayrobdod/pokeemerald/tree/battle_transition/tpp_host)

- Adds a battle transition similar to the one that marks a host battle in twitch play's pokemon's gen 1 and 2 hacks
- Changing `GetTrainerBattleTransition` to use this is left to the user 

![](https://raw.githubusercontent.com/wiki/rayrobdod/pokeemerald/battle_transition_tpphost.gif)

(If I do create other battle transitions, I'd like to provide them a-la-carte, but I'm not sure if that would just make things harder for users without much benefit)

### [image2tiles](https://github.com/rayrobdod/pokeemerald/tree/image2tiles) and [sharedRegionMap](https://github.com/rayrobdod/pokeemerald/tree/sharedRegionMap)

- image2tiles adds a same-named tool that converts an image into a tilemap and tileset
- image2tiles converts the pokenav region map to a plain file, and uses the tool to generate a tilemap and tileset.
  This branch is compare-OK
- sharedRegionMap, in addition to the above, also generates the pokedex region map's tilemap and tileset from this same file.
  This branch is NOT compare-OK

### [easy_chat](https://github.com/rayrobdod/pokeemerald/tree/easy_chat)

- Work in Progress
- The goal is to make the alphabetic sorting of easy_chat words automatic
  - as of d68e21d651edbb0df05df2d73367fc5233059831, can sort the words lists in a particular category,
    but not the referenced categories (i.e. pokemon and moves),
    and this can't really handle the by-letter lists until the reference-categories are handled
- want to keep this compare-OK
