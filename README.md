# ShestakUI with fixes (unofficial builds)

[The official addon](https://github.com/Wetxius/ShestakUI_Forever) plus the fixes listed below, until they are in an official release. GitHub makes a new build by itself when the author releases a new version or a fix changes.

**Unofficial.** If something breaks, try the [official version](https://github.com/Wetxius/ShestakUI_Forever) before you report it to the author.

## Newest build: 1.2.6-build.41

[**Download**](https://github.com/boktai1000/ShestakUI_Forever-builds/releases/download/1.2.6-build.41/ShestakUI-1.2.6-build.41.zip) · Jan 02, 2027, 02:37 UTC · [all builds](https://github.com/boktai1000/ShestakUI_Forever-builds/releases)

Official [1.2.6 at 460c81e](https://github.com/Wetxius/ShestakUI_Forever/commit/460c81e84badb70bc30c4796eeacaf41bb9aec39) + 21 fixes

**Fixes in this build**
- [#29](https://github.com/Wetxius/ShestakUI_Forever/pull/29) [Chat] RealLinks: don't replay Battle.net whispers, fix currency link color (closed)
- [#31](https://github.com/Wetxius/ShestakUI_Forever/pull/31) [AutoInvite] Invite only when the whole whisper is a keyword (closed)
- [#32](https://github.com/Wetxius/ShestakUI_Forever/pull/32) [Summon] Cancel only skips the current summon (closed)
- [#33](https://github.com/Wetxius/ShestakUI_Forever/pull/33) [AutoOpens] Don't open items while trade or auction window is open (closed)
- [#58](https://github.com/Wetxius/ShestakUI_Forever/pull/58) [GroupLoot] Move the default roll frames above the target frame (closed)
- [#59](https://github.com/Wetxius/ShestakUI_Forever/pull/59) [API] Hook SetTexCoord only once per icon (C stack overflow in item flyout) (closed)
- [#73](https://github.com/Wetxius/ShestakUI_Forever/pull/73) [Tooltip] Fix unit names flashing in gold (closed)
- [#75](https://github.com/Wetxius/ShestakUI_Forever/pull/75) [Chat] Fix World refresh popup position and skin (closed)
- [#87](https://github.com/Wetxius/ShestakUI_Forever/pull/87) [ActionBars] Fix empty buttons staying visible (closed)
- [#111](https://github.com/Wetxius/ShestakUI_Forever/pull/111) [Skins] Add skin for Global Ignore List
- [#112](https://github.com/Wetxius/ShestakUI_Forever/pull/112) [Skins] Add skin for Forever Appearance Browser
- [#115](https://github.com/Wetxius/ShestakUI_Forever/pull/115) [Skins] Add skin for LayerSwap (closed)
- [#117](https://github.com/Wetxius/ShestakUI_Forever/pull/117) [Skins] Update AtlasLoot skin for Forever
- [#118](https://github.com/Wetxius/ShestakUI_Forever/pull/118) [Skins] Fix the BigWigs skin
- [#119](https://github.com/Wetxius/ShestakUI_Forever/pull/119) [Skins] Fix the DBM skin
- [fix/arena-frames-right-bars](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/arena-frames-right-bars) (branch without a pull request)
- [fix/merchant-buyback-altclick](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/merchant-buyback-altclick) (branch without a pull request)
- [fix/target-auras-range](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/target-auras-range) (branch without a pull request)
- [fix/unskinned-windows](https://github.com/boktai1000/ShestakUI_Forever/tree/fix/unskinned-windows) (branch without a pull request)
- [fps-memory-every-10-seconds.patch](https://github.com/boktai1000/ShestakUI_Forever-builds/blob/main/patches/fps-memory-every-10-seconds.patch) 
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
