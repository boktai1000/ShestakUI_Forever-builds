# ShestakUI_Forever: automatic test builds

[Wetxius's ShestakUI_Forever](https://github.com/Wetxius/ShestakUI_Forever) at its newest commit, plus the pull requests and branches listed below. GitHub makes a new build by itself when one of them changes.

**Unofficial.** Every build is checked for Lua syntax errors and missing files, but nobody has run it in game. If something breaks, compare with the [official release](https://github.com/Wetxius/ShestakUI_Forever/releases) before you report it to Wetxius.

## Newest build: 1.2.5-build.24

[**Download**](https://github.com/boktai1000/ShestakUI_Forever-builds/releases/download/1.2.5-build.24/ShestakUI_Forever-1.2.5-build.24.zip) · Dec 29, 2026, 09:46 UTC · [all builds](https://github.com/boktai1000/ShestakUI_Forever-builds/releases)

`main` at [681e2fd](https://github.com/Wetxius/ShestakUI_Forever/commit/681e2fdf13659a2e89e394489707a9a07f69659c) + 4 PRs + 5 branches

**Changed since 1.2.5-build.23**
- Updated: [skin/more-addons](https://github.com/boktai1000/ShestakUI_Forever/tree/skin/more-addons)
- Merged into main: [#100](https://github.com/Wetxius/ShestakUI_Forever/pull/100) [Skins] Finish the character window
- Merged into main: [#101](https://github.com/Wetxius/ShestakUI_Forever/pull/101) [Skins] Skin raid info and addon auction tabs
- Merged into main: [#102](https://github.com/Wetxius/ShestakUI_Forever/pull/102) [Skins] Add skin for Mount Journal Enhanced
- `main`: 681e2fd [Skins] Add skin for Simple Addon Manager (#104)
- `main`: a9d29b3 [Skins] Skin NaowhForever's auction house tabs (#103)
- `main`: e821fc7 [Skins] Add skin for Mount Journal Enhanced (#102)
- `main`: 15343f2 [Skins] Skin raid info and addon auction tabs (#101)
- `main`: ea50092 [Skins] Finish the character window (#100)

**In this build**
- [fix/chat-history-names](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/chat-history-names) (`c677b03`, no pull request)
- [skin/more-addons](https://github.com/boktai1000/ShestakUI_Forever/tree/skin/more-addons) (`215a315`, no pull request)
- [fix/unskinned-windows](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/unskinned-windows) (`2cec545`, no pull request)
- [fix/merchant-buyback-altclick](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/merchant-buyback-altclick) (`8655d4d`, no pull request)
- [fix/target-auras-range](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/target-auras-range) (`62b63cb`, no pull request)
- [#87](https://github.com/Wetxius/ShestakUI_Forever/pull/87) [ActionBars] Fix empty buttons staying visible (`f0ab43a`, closed)
- [#75](https://github.com/Wetxius/ShestakUI_Forever/pull/75) [Chat] Fix World refresh popup position and skin (`e9c0d30`, closed)
- [#73](https://github.com/Wetxius/ShestakUI_Forever/pull/73) [Tooltip] Fix unit names flashing in gold (`da343a7`, closed)
- [#29](https://github.com/Wetxius/ShestakUI_Forever/pull/29) [Chat] RealLinks: don't replay Battle.net whispers, fix currency link color (`4860018`, closed)

## Install and update

- instawow: `instawow install github:boktai1000/ShestakUI_Forever-builds`, from then on `instawow update`
- By hand: unzip both folders into `_forever_\Interface\AddOns`

## Settings

- **Build right now:** [Actions](https://github.com/boktai1000/ShestakUI_Forever-builds/actions/workflows/build.yml) > Run workflow
- **Leave a pull request out, keep a closed one in, or add a branch without one:** [edit build.yml](https://github.com/boktai1000/ShestakUI_Forever-builds/edit/main/.github/workflows/build.yml), section "Settings"

Don't edit the other files here, the next build overwrites them.
