# ShestakUI with fixes (unofficial builds)

[The official addon](https://github.com/Wetxius/ShestakUI_Forever) plus the fixes listed below, until they are in an official release. GitHub makes a new build by itself when the author releases a new version or a fix changes.

**Unofficial.** If something breaks, try the [official version](https://github.com/Wetxius/ShestakUI_Forever) before you report it to the author.

## Newest build: 1.2.6-build.36

[**Download**](https://github.com/boktai1000/ShestakUI_Forever-builds/releases/download/1.2.6-build.36/ShestakUI-1.2.6-build.36.zip) · Jan 01, 2027, 06:07 UTC · [all builds](https://github.com/boktai1000/ShestakUI_Forever-builds/releases)

Official [1.2.6 at 411dcf2](https://github.com/Wetxius/ShestakUI_Forever/commit/411dcf208c24ce82568911b4e97c45d0fdc22a64) + 14 fixes

**Fixes in this build**
- [#29](https://github.com/Wetxius/ShestakUI_Forever/pull/29) [Chat] RealLinks: don't replay Battle.net whispers, fix currency link color (closed)
- [#73](https://github.com/Wetxius/ShestakUI_Forever/pull/73) [Tooltip] Fix unit names flashing in gold (closed)
- [#75](https://github.com/Wetxius/ShestakUI_Forever/pull/75) [Chat] Fix World refresh popup position and skin (closed)
- [#87](https://github.com/Wetxius/ShestakUI_Forever/pull/87) [ActionBars] Fix empty buttons staying visible (closed)
- [#109](https://github.com/Wetxius/ShestakUI_Forever/pull/109) [MiniMap] Fix right-click on the group finder eye
- [#110](https://github.com/Wetxius/ShestakUI_Forever/pull/110) [MiniMap] Fix "Guild Finder" text in the menu
- [#111](https://github.com/Wetxius/ShestakUI_Forever/pull/111) [Skins] Add skin for Global Ignore List
- [#112](https://github.com/Wetxius/ShestakUI_Forever/pull/112) [Skins] Add skin for Forever Appearance Browser
- [#113](https://github.com/Wetxius/ShestakUI_Forever/pull/113) [UnitFrames] Keep arena frames off the right bars
- [fix/chat-combat-log-button](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/chat-combat-log-button) (branch without a pull request)
- [fix/merchant-buyback-altclick](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/merchant-buyback-altclick) (branch without a pull request)
- [fix/target-auras-range](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/target-auras-range) (branch without a pull request)
- [fix/unskinned-windows](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/unskinned-windows) (branch without a pull request)
- [skin/more-addons](https://github.com/boktai1000/ShestakUI_Forever/tree/skin/more-addons) (branch without a pull request)

## Install and update

- instawow: `instawow install github:boktai1000/ShestakUI_Forever-builds`, from then on `instawow update`
- By hand: unzip `ShestakUI` and `ShestakUI_Config` into `_forever_\Interface\AddOns`
- Which build is loaded: `/run print(C_AddOns.GetAddOnMetadata("ShestakUI","X-Build"))`

## Settings

- **Build right now:** [Actions](https://github.com/boktai1000/ShestakUI_Forever-builds/actions/workflows/build.yml) > Run workflow
- **Leave a fix out or add one:** [edit build.yml](https://github.com/boktai1000/ShestakUI_Forever-builds/edit/main/.github/workflows/build.yml)

## Source and license

All credit for the addon goes to its author: [Wetxius/ShestakUI_Forever](https://github.com/Wetxius/ShestakUI_Forever). This build has the same license. [changes.patch](changes.patch) is everything that differs from the official version. Apart from that, only the build number is added to the .toc files.
