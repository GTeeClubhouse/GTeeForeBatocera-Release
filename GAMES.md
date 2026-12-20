# GT game folders

Start with one game you own. Find your **exact version** below and copy the whole extracted folder into `roms/goldentee/` on the Batocera share. On the Batocera PC, that's `/userdata/roms/goldentee/`.

Here's how LIVE 2017 should look. I've only shown `game.bin` and `pg_backup/` so you can check the folder layout. Keep the rest of the game files in place too.

```text
roms/goldentee/
└── Golden Tee Live 2017 v12.04.05/
    ├── game.bin
    └── pg_backup/
```

If you open the version folder and see another folder with the same name, you're one level too deep. You should see `game.bin` right away. The installer checks the game and its database backup, so renaming a different version won't work.

Wait for the copy to finish, then [run GTee from Ports](README.md#updates-and-new-games) to pick it up.

## GT LIVE

Keep the extra dot after the `v` for 2013 and 2015. For years with two versions, the folder without `Titan` is the Nighthawk edition. You can have both installed.

```text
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

Yes, `Colletion` really is spelled that way in the original folder. Leave it as shown.

```text
Arcade Colletion v1.05.03
```

## MAME

Keep MAME archives and their dependencies in the normal Batocera `roms/mame/` folder. Their controls and emulator settings remain separate.
