# Idle Obelisk Miner – Christmas Event Planner

An upgrade planner for the Idle Obelisk Miner Christmas event. Enter your in-game levels and it suggests the next purchase for each currency, estimates how far you can get in waves, and rates whether Twisted Tools pays back.

- Three tabs: the Christmas Event planner, a fishing calculator (`fishing.html`, paste the game's exportstats JSON) and the Post OB37 Plat Strat checklist. Open `#fishing` or `#checklist` to land on a tab.
- English by default, Turkish via the EN | TR toggle; the language is shared between the tabs.
- No sign-in. Each visitor gets a personal 12-character code; open "Copy my link" on another device to sync progress (fishing settings and checklist ticks sync with the same code).

## Setup

1. Create a free Supabase project and run `supabase.sql` once in the SQL Editor.
2. Put the project URL and the **publishable** key into `SUPA_URL` / `SUPA_KEY` near the top of the script in `index.html`. Leave them empty to run without sync (browser storage only).
3. Serve `index.html` from any static host (GitHub Pages: Settings → Pages → Deploy from branch → `main` / root).

## Credits and license

Upgrade costs and game data are adapted from the [Idle Obelisk Miner Wiki](https://shminer.miraheze.org/), which is licensed under [CC BY-NC-SA 4.0](https://creativecommons.org/licenses/by-nc-sa/4.0/). The adapted data in this repository is shared under the same license. Changes: reorganized into the planner's upgrade tables.

This is a free, non-commercial fan tool built with the help of AI (Claude). It is not affiliated with the game's developers.
