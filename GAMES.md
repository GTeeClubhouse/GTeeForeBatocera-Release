# GT game folders and compatibility

Use only game backups you own and have the right to use. Copy each complete, extracted game folder to `roms/goldentee/` on the Batocera share or `/userdata/roms/goldentee/` on the PC. Match the folder name and version exactly.

[GT LIVE](#gt-live) · [GT PGA TOUR](#gt-pga-tour) · [Arcade Collection](#arcade-collection) · [Power Putt](#power-putt) · [Silver Strike](#silver-strike) · [Target Toss Pro](#target-toss-pro)

## Hardware and known issues

All 40 editions have reached gameplay in testing across multiple builds. Coverage varies by game and PC. A folder match only means the installer recognizes that edition.

| Tested PC | Batocera 44 image | Gameplay tests |
|---|---|---|
| Intel Core i7-6700K with Intel HD Graphics 530 | Standard x86-64 | All 40 editions started using the v160 launcher. All 24 LIVE editions, including Titan, and both Power Putt games averaged about 30 FPS in short gameplay tests. |
| Intel Core i7-6700K with NVIDIA GeForce RTX 2070 SUPER | Standard x86-64 | All 40 games started. Both Power Putt editions scored without adding credit. |
| AMD Ryzen 7 5800H with integrated Radeon graphics | 2013+ | All 40 games started. Both Power Putt editions accepted a shot after more than a minute of waiting. |

**Intel HD Graphics 530** ran PGA TOUR at roughly 12–27 FPS depending on the edition. The v160 launcher corrected the missing golfer clothing in the PGA TOUR 2027 test and the train rendering in Power Putt LIVE 2013. We tested short gameplay sequences at 1080p with simulated controls. Other Intel GPUs may behave differently.

The NVIDIA and Radeon checks used the v156 game files before packaging, with simulated controls and temporary saves. We checked Auto, On and Off for all 40 games on both PCs. Full rounds, other CPU and GPU combinations and long-term score retention still need testing. Some PCs using the Batocera 2013+ image can show a black screen at launch. The standard PC image is another tested option. [Troubleshooting](README.md#troubleshooting)

- **GTeeNET since v159** — [Online setup](README.md#gteenet) supports LIVE 2021 Titan, LIVE 2026 and PGA TOUR 2021 and 2026. Original folders stay in place.
- **Shot Shaper in v158** — All 40 games have charts. Hold Help for one second to toggle visibility. [System settings](README.md#system-settings) also explain Arcade Collection’s chart selector and shared initials for 37 games.
- **GT golf** — Leave [Home Edition on Auto](README.md#system-settings) for Free Play in LIVE 2006–2012 and Home Edition in later LIVE and PGA TOUR games.
- **Silver Strike Bowling 1.01.10** — Build 155 fixes a startup crash on the Radeon test PC. Bowling reached the lane and scored a roll on both PCs.
- **GT LIVE 2018 and 2019** — The test PC with Radeon graphics showed a Cooling System icon before player selection. The cause is still under investigation. If you see it, include your PC model and Batocera image in your report.
- **Arcade Collection** — Its six modes share one entry. Auto selects Free Play. Use a trackball or analog stick for bowling.
- **Silver Strike and Target Toss Pro** — Auto selects Free Play in all seven editions. Use a trackball or analog stick for Silver Strike X. A digital throw can exclude the score from statistics and leaderboards.
- **Power Putt** — Leave Home Edition on Auto for Free Play in both 2012 and 2013. The launcher turns off Shot Timeout during play.

## Folder Structure

Open your game folder once. You should see both items shown below. Keep all other files and subfolders in place.

```text
roms/goldentee/
└── Golden Tee Live 2017 v12.04.05/
    ├── game.bin
    └── pg_backup/
```

Avoid duplicate nested folders. GTee checks `game.bin` and the database backup in `pg_backup/` against the selected version. Use the matching original files even if another edition has a similar name.

After all transfers finish, follow the [online installation](README.md#online-install-recommended), [offline installation](README.md#offline-install) or [new game instructions](README.md#updates-and-new-games).

## GT LIVE

The 2013 and 2015 folder names include a period after `v`. For years with two versions, the folder without `Titan` is the Nighthawk edition. Both editions can be installed together.

```text
Golden Tee Live 2006 v1.00.48
Golden Tee Live 2007 v2.00.20
Golden Tee Live 2008 v3.00.12
Golden Tee Live 2009 v4.00.07
Golden Tee Live 2010 v5.00.10
Golden Tee Live 2011 v6.00.09
Golden Tee Live 2012 v7.00.10
Golden Tee Live 2013 v.8.05.09
Golden Tee Live 2014 v9.04.09
Golden Tee Live 2015 v.10.04.06
Golden Tee Live 2016 v11.04.10
Golden Tee Live 2017 v12.04.05
Golden Tee Live 2018 v13.04.24
Golden Tee Live 2019 v14.04.13
Golden Tee Live 2020 v15.04.08
Golden Tee Live 2021 Titan v16.05.15
Golden Tee Live 2021 v16.04.15
Golden Tee Live 2022 Titan v17.05.19
Golden Tee Live 2022 v17.04.19
Golden Tee Live 2023-2024 Titan v18.05.15
Golden Tee Live 2023-2024 v18.04.15
Golden Tee Live 2025 Titan v19.05.09
Golden Tee Live 2025 v19.04.09
Golden Tee Live 2026 v20.05.06
```

## GT PGA TOUR

For 2023–2024, use the version marked `(REPACK)`, including the parentheses in the folder name.

```text
Golden Tee PGA TOUR 2021 v50.05.00
Golden Tee PGA TOUR 2022 v51.05.19
Golden Tee PGA TOUR 2023-2024 v52.05.15 (REPACK)
Golden Tee PGA TOUR 2025 v53.05.09
Golden Tee PGA TOUR 2026 v54.05.06
Golden Tee PGA TOUR 2027 v55.05.01
```

## Arcade Collection

Keep the original spelling of `Colletion`. One folder covers Classic Bowling, Spare Challenge, Flash Bowling, Power Putt, Lawn Darts and Bags.

```text
Arcade Colletion v1.05.03
```

## Power Putt

```text
Power Putt Live 2012 v1.01.08
Power Putt Live 2013 v2.01.10
```

## Silver Strike

For Silver Strike X, use the folder named `Silver Strike Bowling v3.05.05`. Keep the lowercase `(repack)` suffix for Silver Strike LIVE.

```text
Silver Strike Bowling v1.01.10
Silver Strike 2007 Bowler's Club v1.00.22
Silver Strike 2009 Bowler's Club v2.00.13
Silver Strike Bowling v3.05.05
Silver Strike Bowling Live v3.02.07 (repack)
```

## Target Toss Pro

```text
Target Toss Pro Bags v1.00.10
Target Toss Pro Lawn Darts & Bags v2.00.05
```
