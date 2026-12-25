# ShestakUI_Forever: automatic test builds

[Wetxius's ShestakUI_Forever](https://github.com/Wetxius/ShestakUI_Forever) at its newest commit, plus the open pull requests. GitHub makes a new build by itself when one of them changes.

**Unofficial.** Every build is checked for Lua syntax errors and missing files, but nobody has run it in game. If something breaks, compare with the [official release](https://github.com/Wetxius/ShestakUI_Forever/releases) before you report it to Wetxius.

## Newest build: 1.2.4-build.2

[**Download**](https://github.com/boktai1000/ShestakUI_Forever-builds/releases/download/1.2.4-build.2/ShestakUI_Forever-1.2.4-build.2.zip) · Dec 25, 2026, 10:11 UTC · [all builds](https://github.com/boktai1000/ShestakUI_Forever-builds/releases)

`main` at [c57c7f2](https://github.com/Wetxius/ShestakUI_Forever/commit/c57c7f2694ba981f6f682b4b244d3199bb923bd4) + 16 PRs

**Changed since 1.2.4-build.1**
- Closed, no longer in the build: [#66](https://github.com/Wetxius/ShestakUI_Forever/pull/66) [Nameplates] Show Korean and Chinese names instead of boxes
- `main`: c57c7f2 Added font object to resolve problem with asian letter.

**In this build**
- [#88](https://github.com/Wetxius/ShestakUI_Forever/pull/88) [Skins] Add NaowhForever skin (`4dd1e4b`, draft)
- [#87](https://github.com/Wetxius/ShestakUI_Forever/pull/87) [ActionBars] Fix empty buttons on stance change (`f0ab43a`, draft)
- [#86](https://github.com/Wetxius/ShestakUI_Forever/pull/86) [Skins] Update Capping skin, add enemies frame (`8204ad0`)
- [#85](https://github.com/Wetxius/ShestakUI_Forever/pull/85) [RaidFrames] Simplify auto layout switch (`c31a373`)
- [#84](https://github.com/Wetxius/ShestakUI_Forever/pull/84) [Movers] Share code for arrows and mouse wheel (`6165e8d`)
- [#83](https://github.com/Wetxius/ShestakUI_Forever/pull/83) [ActionBars] Share layout code of the bars (`c775b45`)
- [#82](https://github.com/Wetxius/ShestakUI_Forever/pull/82) [Config] Remove repeated code in options window (`5616942`)
- [#81](https://github.com/Wetxius/ShestakUI_Forever/pull/81) [Skins] Remove repeated code in alert frames (`f38d302`)
- [#79](https://github.com/Wetxius/ShestakUI_Forever/pull/79) [MoveBlizzFrames] Fix windows opened on demand (`6b33596`)
- [#77](https://github.com/Wetxius/ShestakUI_Forever/pull/77) [Skins] Finish the Postal / Posty Forever skin (`8cb9034`)
- [#75](https://github.com/Wetxius/ShestakUI_Forever/pull/75) [Chat] Fix World refresh popup position and skin (`e9c0d30`)
- [#74](https://github.com/Wetxius/ShestakUI_Forever/pull/74) [Skins] Update Skada skin for Skada 2.8+ (`04e460d`)
- [#57](https://github.com/Wetxius/ShestakUI_Forever/pull/57) [UnitFrames] Stop using BIG_DEFENSIVE/EXTERNAL_DEFENSIVE aura filters (Forever ignores them) (`2a7ccb8`)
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
