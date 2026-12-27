# ShestakUI_Forever: automatic test builds

[Wetxius's ShestakUI_Forever](https://github.com/Wetxius/ShestakUI_Forever) at its newest commit, plus the open pull requests. GitHub makes a new build by itself when one of them changes.

**Unofficial.** Every build is checked for Lua syntax errors and missing files, but nobody has run it in game. If something breaks, compare with the [official release](https://github.com/Wetxius/ShestakUI_Forever/releases) before you report it to Wetxius.

## Newest build: 1.2.5-build.8

[**Download**](https://github.com/boktai1000/ShestakUI_Forever-builds/releases/download/1.2.5-build.8/ShestakUI_Forever-1.2.5-build.8.zip) · Dec 27, 2026, 16:31 UTC · [all builds](https://github.com/boktai1000/ShestakUI_Forever-builds/releases)

`main` at [561322f](https://github.com/Wetxius/ShestakUI_Forever/commit/561322fb4b1ce076aa9ef85082dbea6f92c21577) + 0 PRs

**Left out**
- `main`, commits after 561322f: `ShestakUI/Core/Launch.lua` has a Lua error in line 216: ')' expected (to close '(' at line 212) near 'end'

**Changed since 1.2.5-build.7**
- Merged into main: [#25](https://github.com/Wetxius/ShestakUI_Forever/pull/25) [Loot] Rewrite the master loot menu
- Closed, no longer in the build: [#29](https://github.com/Wetxius/ShestakUI_Forever/pull/29) [Chat] RealLinks: don't replay Battle.net whispers, fix currency link color
- Closed, no longer in the build: [#53](https://github.com/Wetxius/ShestakUI_Forever/pull/53) [Chat] Fix wrong friend in restored whispers
- Merged into main: [#74](https://github.com/Wetxius/ShestakUI_Forever/pull/74) [Skins] Update Skada skin for Skada 2.8+
- Closed, no longer in the build: [#75](https://github.com/Wetxius/ShestakUI_Forever/pull/75) [Chat] Fix World refresh popup position and skin
- Merged into main: [#79](https://github.com/Wetxius/ShestakUI_Forever/pull/79) [MoveBlizzFrames] Fix windows opened on demand
- Merged into main: [#81](https://github.com/Wetxius/ShestakUI_Forever/pull/81) [Skins] Remove repeated code in alert frames
- Closed, no longer in the build: [#82](https://github.com/Wetxius/ShestakUI_Forever/pull/82) [Config] Remove repeated code in options window
- Closed, no longer in the build: [#84](https://github.com/Wetxius/ShestakUI_Forever/pull/84) [Movers] Share code for arrows and mouse wheel
- Merged into main: [#86](https://github.com/Wetxius/ShestakUI_Forever/pull/86) [Skins] Update Capping skin, add enemies frame
- Closed, no longer in the build: [#87](https://github.com/Wetxius/ShestakUI_Forever/pull/87) [ActionBars] Fix empty buttons staying visible
- Merged into main: [#88](https://github.com/Wetxius/ShestakUI_Forever/pull/88) [Skins] Add NaowhForever skin
- `main`: 561322f [Skins] Remove repeated code in alert frames (#81)
- `main`: 6b3f95c [Skins] Update Skada skin for Skada 2.8+ (#74)
- `main`: 90b3a1f [Skins] Update Capping skin, add enemies frame (#86)
- `main`: efc6b32 [Skins] Add NaowhForever skin (#88)
- `main`: a2a02b3 [Loot] Rewrite the master loot menu (#25)
- `main`: cc22e90 [MoveBlizzFrames] Fix windows opened on demand (#79)

## Install and update

- instawow: `instawow install github:boktai1000/ShestakUI_Forever-builds`, from then on `instawow update`
- By hand: unzip both folders into `_forever_\Interface\AddOns`

## Settings

- **Build right now:** [Actions](https://github.com/boktai1000/ShestakUI_Forever-builds/actions/workflows/build.yml) > Run workflow
- **Leave a pull request out, or let someone else's in:** [edit build.yml](https://github.com/boktai1000/ShestakUI_Forever-builds/edit/main/.github/workflows/build.yml), section "Settings"

Don't edit the other files here, the next build overwrites them.
