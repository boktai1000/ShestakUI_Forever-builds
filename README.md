# ShestakUI_Forever: automatic test builds

[Wetxius's ShestakUI_Forever](https://github.com/Wetxius/ShestakUI_Forever) at its newest commit, plus the pull requests and branches listed below. GitHub makes a new build by itself when one of them changes.

**Unofficial.** Every build is checked for Lua syntax errors and missing files, but nobody has run it in game. If something breaks, compare with the [official release](https://github.com/Wetxius/ShestakUI_Forever/releases) before you report it to Wetxius.

## Newest build: 1.2.5-build.20

[**Download**](https://github.com/boktai1000/ShestakUI_Forever-builds/releases/download/1.2.5-build.20/ShestakUI_Forever-1.2.5-build.20.zip) · Dec 28, 2026, 18:52 UTC · [all builds](https://github.com/boktai1000/ShestakUI_Forever-builds/releases)

`main` at [d2a4866](https://github.com/Wetxius/ShestakUI_Forever/commit/d2a48665a02df8162cee2bd80578a89d79fff23a) + 5 PRs + 5 branches

**Changed since 1.2.5-build.19**
- Updated: [fix/unskinned-windows](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/unskinned-windows)
- New: [#100](https://github.com/Wetxius/ShestakUI_Forever/pull/100) [Skins] Finish the character window
- Merged into main: [skin/posty](https://github.com/boktai1000/ShestakUI_Forever/tree/skin/posty)
- Merged into main: [skin/capping-sides](https://github.com/boktai1000/ShestakUI_Forever/tree/skin/capping-sides)
- `main`: d2a4866 [Skins] Added frame.ShadowOverlay check.
- `main`: 3e20a68 [Skins] Follow Capping's new side options (#97)
- `main`: a700c73 [Skins] Update Posty skin for Posty 1.2.0 (#96)
- `main`: 5955ca0 [Skins] Add skin for Mounts, Pets and Toys (#98)
- `main`: 9f535df [ClassMana] Don't show dash when power is off.

**In this build**
- [fix/chat-history-names](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/chat-history-names) (`f8ad208`, no pull request)
- [skin/more-addons](https://github.com/boktai1000/ShestakUI_Forever/tree/skin/more-addons) (`e5bde00`, no pull request)
- [fix/unskinned-windows](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/unskinned-windows) (`9319b8a`, no pull request)
- [fix/merchant-buyback-altclick](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/merchant-buyback-altclick) (`8655d4d`, no pull request)
- [fix/target-auras-range](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/target-auras-range) (`62b63cb`, no pull request)
- [#100](https://github.com/Wetxius/ShestakUI_Forever/pull/100) [Skins] Finish the character window (`566465d`)
- [#87](https://github.com/Wetxius/ShestakUI_Forever/pull/87) [ActionBars] Fix empty buttons staying visible (`f0ab43a`, closed)
- [#75](https://github.com/Wetxius/ShestakUI_Forever/pull/75) [Chat] Fix World refresh popup position and skin (`e9c0d30`, closed)
- [#73](https://github.com/Wetxius/ShestakUI_Forever/pull/73) [Tooltip] Fix unit names flashing in gold (`da343a7`, closed)
- [#29](https://github.com/Wetxius/ShestakUI_Forever/pull/29) [Chat] RealLinks: don't replay Battle.net whispers, fix currency link color (`4860018`, closed)

Note: already merged into main, can be removed from the ALSO setting: [skin/posty](https://github.com/boktai1000/ShestakUI_Forever/tree/skin/posty), [skin/capping-sides](https://github.com/boktai1000/ShestakUI_Forever/tree/skin/capping-sides).

## Install and update

- instawow: `instawow install github:boktai1000/ShestakUI_Forever-builds`, from then on `instawow update`
- By hand: unzip both folders into `_forever_\Interface\AddOns`

## Settings

- **Build right now:** [Actions](https://github.com/boktai1000/ShestakUI_Forever-builds/actions/workflows/build.yml) > Run workflow
- **Leave a pull request out, keep a closed one in, or add a branch without one:** [edit build.yml](https://github.com/boktai1000/ShestakUI_Forever-builds/edit/main/.github/workflows/build.yml), section "Settings"

Don't edit the other files here, the next build overwrites them.
