# ShestakUI_Forever: automatic test builds

[Wetxius's ShestakUI_Forever](https://github.com/Wetxius/ShestakUI_Forever) at its newest commit, plus the pull requests and branches listed below. GitHub makes a new build by itself when one of them changes.

**Unofficial.** Every build is checked for Lua syntax errors and missing files, but nobody has run it in game. If something breaks, compare with the [official release](https://github.com/Wetxius/ShestakUI_Forever/releases) before you report it to Wetxius.

## Newest build: 1.2.5-build.18

[**Download**](https://github.com/boktai1000/ShestakUI_Forever-builds/releases/download/1.2.5-build.18/ShestakUI_Forever-1.2.5-build.18.zip) · Dec 28, 2026, 07:50 UTC · [all builds](https://github.com/boktai1000/ShestakUI_Forever-builds/releases)

`main` at [17bb83b](https://github.com/Wetxius/ShestakUI_Forever/commit/17bb83bd9e024c9cb0fea1d77edc3dbfacea29bb) + 4 PRs + 8 branches

**Changed since 1.2.5-build.17**
- New: [fix/chat-history-names](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/chat-history-names)
- Closed, no longer in the build: [#53](https://github.com/Wetxius/ShestakUI_Forever/pull/53) [Chat] Fix wrong friend in restored whispers
- `main`: 17bb83b [History] Prevent secret error.
- `main`: 02402ff Use DEFAULT_CHAT_FRAME with "temp".

**In this build**
- [fix/chat-history-names](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/chat-history-names) (`f8ad208`, no pull request)
- [skin/capping-sides](https://github.com/boktai1000/ShestakUI_Forever/tree/skin/capping-sides) (`caf14df`, no pull request)
- [skin/posty](https://github.com/boktai1000/ShestakUI_Forever/tree/skin/posty) (`f00696a`, no pull request)
- [skin/more-addons](https://github.com/boktai1000/ShestakUI_Forever/tree/skin/more-addons) (`e5bde00`, no pull request)
- [fix/unskinned-windows](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/unskinned-windows) (`fc600a6`, no pull request)
- [fix/merchant-buyback-altclick](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/merchant-buyback-altclick) (`8655d4d`, no pull request)
- [fix/target-auras-range](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/target-auras-range) (`62b63cb`, no pull request)
- [fix/raid-clicks-in-combat](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/raid-clicks-in-combat) (`d0d75d6`, no pull request)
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
