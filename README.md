# ShestakUI_Forever: automatic test builds

[Wetxius's ShestakUI_Forever](https://github.com/Wetxius/ShestakUI_Forever) at its newest commit, plus the pull requests and branches listed below. GitHub makes a new build by itself when one of them changes.

**Unofficial.** Every build is checked for Lua syntax errors and missing files, but nobody has run it in game. If something breaks, compare with the [official release](https://github.com/Wetxius/ShestakUI_Forever/releases) before you report it to Wetxius.

## Newest build: 1.2.5-build.9

[**Download**](https://github.com/boktai1000/ShestakUI_Forever-builds/releases/download/1.2.5-build.9/ShestakUI_Forever-1.2.5-build.9.zip) · Dec 27, 2026, 19:32 UTC · [all builds](https://github.com/boktai1000/ShestakUI_Forever-builds/releases)

`main` at [2c56d2c](https://github.com/Wetxius/ShestakUI_Forever/commit/2c56d2c1746299aef7c7671991b8c886e9ca5f93) + 5 PRs + 2 branches

**Changed since 1.2.5-build.8**
- New: [fix/target-auras-range](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/target-auras-range)
- New: [fix/raid-clicks-in-combat](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/raid-clicks-in-combat)
- New: [#87](https://github.com/Wetxius/ShestakUI_Forever/pull/87) [ActionBars] Fix empty buttons staying visible
- New: [#75](https://github.com/Wetxius/ShestakUI_Forever/pull/75) [Chat] Fix World refresh popup position and skin
- New: [#73](https://github.com/Wetxius/ShestakUI_Forever/pull/73) [Tooltip] Fix unit names flashing in gold
- New: [#53](https://github.com/Wetxius/ShestakUI_Forever/pull/53) [Chat] Fix wrong friend in restored whispers
- New: [#29](https://github.com/Wetxius/ShestakUI_Forever/pull/29) [Chat] RealLinks: don't replay Battle.net whispers, fix currency link color
- `main`: 2c56d2c Typo
- `main`: c63c340 Fixed create new tab error.
- `main`: 9a2e3fa Use delay for welcome message.

**In this build**
- [fix/target-auras-range](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/target-auras-range) (`62b63cb`, no pull request)
- [fix/raid-clicks-in-combat](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/raid-clicks-in-combat) (`d0d75d6`, no pull request)
- [#87](https://github.com/Wetxius/ShestakUI_Forever/pull/87) [ActionBars] Fix empty buttons staying visible (`f0ab43a`, closed)
- [#75](https://github.com/Wetxius/ShestakUI_Forever/pull/75) [Chat] Fix World refresh popup position and skin (`e9c0d30`, closed)
- [#73](https://github.com/Wetxius/ShestakUI_Forever/pull/73) [Tooltip] Fix unit names flashing in gold (`da343a7`, closed)
- [#53](https://github.com/Wetxius/ShestakUI_Forever/pull/53) [Chat] Fix wrong friend in restored whispers (`eca0682`, closed)
- [#29](https://github.com/Wetxius/ShestakUI_Forever/pull/29) [Chat] RealLinks: don't replay Battle.net whispers, fix currency link color (`4860018`, closed)

## Install and update

- instawow: `instawow install github:boktai1000/ShestakUI_Forever-builds`, from then on `instawow update`
- By hand: unzip both folders into `_forever_\Interface\AddOns`

## Settings

- **Build right now:** [Actions](https://github.com/boktai1000/ShestakUI_Forever-builds/actions/workflows/build.yml) > Run workflow
- **Leave a pull request out, keep a closed one in, or add a branch without one:** [edit build.yml](https://github.com/boktai1000/ShestakUI_Forever-builds/edit/main/.github/workflows/build.yml), section "Settings"

Don't edit the other files here, the next build overwrites them.
