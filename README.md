# ShestakUI_Forever: automatic test builds

[Wetxius's ShestakUI_Forever](https://github.com/Wetxius/ShestakUI_Forever) at its newest commit, plus the open pull requests. GitHub makes a new build by itself when one of them changes.

**Unofficial.** Every build is checked for Lua syntax errors and missing files, but nobody has run it in game. If something breaks, compare with the [official release](https://github.com/Wetxius/ShestakUI_Forever/releases) before you report it to Wetxius.

## Newest build: 1.2.5-build.5

[**Download**](https://github.com/boktai1000/ShestakUI_Forever-builds/releases/download/1.2.5-build.5/ShestakUI_Forever-1.2.5-build.5.zip) · Dec 26, 2026, 15:20 UTC · [all builds](https://github.com/boktai1000/ShestakUI_Forever-builds/releases)

`main` at [c95f984](https://github.com/Wetxius/ShestakUI_Forever/commit/c95f984642945bf4e4eb9ce16d886efd7ba70a33) + 11 PRs

**Left out**
- [#88](https://github.com/Wetxius/ShestakUI_Forever/pull/88) [Skins] Add NaowhForever skin: conflicts with the newest code on main in `ShestakUI/ShestakUI.toc`

**Changed since 1.2.4-build.4**
- Closed, no longer in the build: [#57](https://github.com/Wetxius/ShestakUI_Forever/pull/57) [UnitFrames] Stop using BIG_DEFENSIVE/EXTERNAL_DEFENSIVE aura filters (Forever ignores them)
- Merged into main: [#77](https://github.com/Wetxius/ShestakUI_Forever/pull/77) [Skins] Finish the Postal / Posty Forever skin
- Closed, no longer in the build: [#83](https://github.com/Wetxius/ShestakUI_Forever/pull/83) [ActionBars] Share layout code of the bars
- Closed, no longer in the build: [#85](https://github.com/Wetxius/ShestakUI_Forever/pull/85) [RaidFrames] Simplify auto layout switch
- `main`: c95f984 [Skins] Finish the Postal / Posty Forever skin (#77)
- `main`: df88853 Updated version to 1.2.5.
- `main`: 64ee749 [Skins] Fixed quest reward icon.

**In this build**
- [#87](https://github.com/Wetxius/ShestakUI_Forever/pull/87) [ActionBars] Fix empty buttons on stance change (`f0ab43a`, draft)
- [#86](https://github.com/Wetxius/ShestakUI_Forever/pull/86) [Skins] Update Capping skin, add enemies frame (`8204ad0`)
- [#84](https://github.com/Wetxius/ShestakUI_Forever/pull/84) [Movers] Share code for arrows and mouse wheel (`6165e8d`)
- [#82](https://github.com/Wetxius/ShestakUI_Forever/pull/82) [Config] Remove repeated code in options window (`5616942`)
- [#81](https://github.com/Wetxius/ShestakUI_Forever/pull/81) [Skins] Remove repeated code in alert frames (`f38d302`)
- [#79](https://github.com/Wetxius/ShestakUI_Forever/pull/79) [MoveBlizzFrames] Fix windows opened on demand (`6b33596`)
- [#75](https://github.com/Wetxius/ShestakUI_Forever/pull/75) [Chat] Fix World refresh popup position and skin (`e9c0d30`)
- [#74](https://github.com/Wetxius/ShestakUI_Forever/pull/74) [Skins] Update Skada skin for Skada 2.8+ (`04e460d`)
- [#53](https://github.com/Wetxius/ShestakUI_Forever/pull/53) [Chat] Stop restored Battle.net names from pointing to the wrong friend (`eca0682`)
- [#29](https://github.com/Wetxius/ShestakUI_Forever/pull/29) [Chat] RealLinks: don't replay Battle.net whispers, fix currency link color (`4860018`)
- [#25](https://github.com/Wetxius/ShestakUI_Forever/pull/25) [Loot] Fix Lua error when the master looter clicks an item (`9288a88`)

## Install and update

- instawow: `instawow install github:boktai1000/ShestakUI_Forever-builds`, from then on `instawow update`
- By hand: unzip both folders into `_forever_\Interface\AddOns`

## Settings

- **Build right now:** [Actions](https://github.com/boktai1000/ShestakUI_Forever-builds/actions/workflows/build.yml) > Run workflow
- **Leave a pull request out, or let someone else's in:** [edit build.yml](https://github.com/boktai1000/ShestakUI_Forever-builds/edit/main/.github/workflows/build.yml), section "Settings"

Don't edit the other files here, the next build overwrites them.
