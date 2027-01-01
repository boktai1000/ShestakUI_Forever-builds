# ShestakUI_Forever: automatic test builds

[Wetxius's ShestakUI_Forever](https://github.com/Wetxius/ShestakUI_Forever) at its newest commit, plus the pull requests and branches listed below. GitHub makes a new build by itself when one of them changes.

**Unofficial.** Every build is checked for Lua syntax errors and missing files, but nobody has run it in game. If something breaks, compare with the [official release](https://github.com/Wetxius/ShestakUI_Forever/releases) before you report it to Wetxius.

## Newest build: 1.2.6-build.35

[**Download**](https://github.com/boktai1000/ShestakUI_Forever-builds/releases/download/1.2.6-build.35/ShestakUI_Forever-1.2.6-build.35.zip) · Jan 01, 2027, 03:38 UTC · [all builds](https://github.com/boktai1000/ShestakUI_Forever-builds/releases)

`main` at [411dcf2](https://github.com/Wetxius/ShestakUI_Forever/commit/411dcf208c24ce82568911b4e97c45d0fdc22a64) + 9 PRs + 5 branches

**Changed since 1.2.6-build.34**
- New: [fix/chat-combat-log-button](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/chat-combat-log-button)
- Now a pull request: [#113](https://github.com/Wetxius/ShestakUI_Forever/pull/113) [UnitFrames] Keep arena frames off the right bars (was the branch `fix/arena-frames-right-bars`)

**In this build**
- [fix/chat-combat-log-button](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/chat-combat-log-button) (`38c2fab`, no pull request)
- [skin/more-addons](https://github.com/boktai1000/ShestakUI_Forever/tree/skin/more-addons) (`3b7ba92`, no pull request)
- [fix/unskinned-windows](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/unskinned-windows) (`2cec545`, no pull request)
- [fix/merchant-buyback-altclick](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/merchant-buyback-altclick) (`8655d4d`, no pull request)
- [fix/target-auras-range](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/target-auras-range) (`62b63cb`, no pull request)
- [#113](https://github.com/Wetxius/ShestakUI_Forever/pull/113) [UnitFrames] Keep arena frames off the right bars (`504e3e5`)
- [#112](https://github.com/Wetxius/ShestakUI_Forever/pull/112) [Skins] Add skin for Forever Appearance Browser (`301f828`)
- [#111](https://github.com/Wetxius/ShestakUI_Forever/pull/111) [Skins] Add skin for Global Ignore List (`7c85b1b`)
- [#110](https://github.com/Wetxius/ShestakUI_Forever/pull/110) [MiniMap] Fix "Guild Finder" text in the menu (`fca4748`)
- [#109](https://github.com/Wetxius/ShestakUI_Forever/pull/109) [MiniMap] Fix right-click on the group finder eye (`9310bcf`)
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
