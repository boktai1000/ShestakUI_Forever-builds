# ShestakUI_Forever: automatic test builds

[Wetxius's ShestakUI_Forever](https://github.com/Wetxius/ShestakUI_Forever) at its newest commit, plus the open pull requests. GitHub makes a new build by itself when one of them changes.

**Unofficial.** Every build is checked for Lua syntax errors and missing files, but nobody has run it in game. If something breaks, compare with the [official release](https://github.com/Wetxius/ShestakUI_Forever/releases) before you report it to Wetxius.

## Newest build: 1.2.5-build.7

[**Download**](https://github.com/boktai1000/ShestakUI_Forever-builds/releases/download/1.2.5-build.7/ShestakUI_Forever-1.2.5-build.7.zip) · Dec 27, 2026, 09:30 UTC · [all builds](https://github.com/boktai1000/ShestakUI_Forever-builds/releases)

`main` at [0f49fc0](https://github.com/Wetxius/ShestakUI_Forever/commit/0f49fc082698eeb8ddaf0aa1edacb849519f565b) + 12 PRs

**Changed since 1.2.5-build.6**
- New: [#88](https://github.com/Wetxius/ShestakUI_Forever/pull/88) [Skins] Add NaowhForever skin
- `main`: 0f49fc0 [Maps] Fix blocked quest pins in combat.

**In this build**
- [#88](https://github.com/Wetxius/ShestakUI_Forever/pull/88) [Skins] Add NaowhForever skin (`e0c0f6f`)
- [#87](https://github.com/Wetxius/ShestakUI_Forever/pull/87) [ActionBars] Fix empty buttons staying visible (`f0ab43a`, draft)
- [#86](https://github.com/Wetxius/ShestakUI_Forever/pull/86) [Skins] Update Capping skin, add enemies frame (`8204ad0`)
- [#84](https://github.com/Wetxius/ShestakUI_Forever/pull/84) [Movers] Share code for arrows and mouse wheel (`6165e8d`)
- [#82](https://github.com/Wetxius/ShestakUI_Forever/pull/82) [Config] Remove repeated code in options window (`5616942`)
- [#81](https://github.com/Wetxius/ShestakUI_Forever/pull/81) [Skins] Remove repeated code in alert frames (`f38d302`)
- [#79](https://github.com/Wetxius/ShestakUI_Forever/pull/79) [MoveBlizzFrames] Fix windows opened on demand (`2488e84`)
- [#75](https://github.com/Wetxius/ShestakUI_Forever/pull/75) [Chat] Fix World refresh popup position and skin (`e9c0d30`)
- [#74](https://github.com/Wetxius/ShestakUI_Forever/pull/74) [Skins] Update Skada skin for Skada 2.8+ (`04e460d`)
- [#53](https://github.com/Wetxius/ShestakUI_Forever/pull/53) [Chat] Fix wrong friend in restored whispers (`eca0682`)
- [#29](https://github.com/Wetxius/ShestakUI_Forever/pull/29) [Chat] RealLinks: don't replay Battle.net whispers, fix currency link color (`4860018`)
- [#25](https://github.com/Wetxius/ShestakUI_Forever/pull/25) [Loot] Rewrite the master loot menu (`9288a88`)

## Install and update

- instawow: `instawow install github:boktai1000/ShestakUI_Forever-builds`, from then on `instawow update`
- By hand: unzip both folders into `_forever_\Interface\AddOns`

## Settings

- **Build right now:** [Actions](https://github.com/boktai1000/ShestakUI_Forever-builds/actions/workflows/build.yml) > Run workflow
- **Leave a pull request out, or let someone else's in:** [edit build.yml](https://github.com/boktai1000/ShestakUI_Forever-builds/edit/main/.github/workflows/build.yml), section "Settings"

Don't edit the other files here, the next build overwrites them.
