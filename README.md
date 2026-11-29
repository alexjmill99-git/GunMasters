# Gun Masters

A Roblox shooter where players fight with weapons across classes (pistol, SMG, rifle, shotgun, sniper, heavy), earn cash, buy armor and precision upgrades in the shop, and collect pets. Monetized through gamepasses, cash and gem packs, and boosts.

### Genre

Gun Masters is a Roblox "simulator" game. This genre grew out of incremental (idle/clicker) games such as *AdVenture Capitalist* and *Cookie Clicker*. In those games, players click to earn currency, spend it on upgrades that multiply their earnings, and repeat the loop to make numbers grow faster and faster.

Roblox simulators brought that loop into a 3D multiplayer setting:

- **Core action loop:** a simple repeated action (in this case, shooting) earns a resource.
- **Sell and spend:** the resource is converted into cash, which buys stronger gear and stat upgrades.
- **Escalating progression:** each upgrade tier costs more but earns more, so players always have a next goal.
- **Collectibles and multipliers:** pets and boosts multiply earnings and give players something to collect.
- **Monetization:** gamepasses, currency packs and timed boosts let players speed up progression, which is where most of the game's revenue came from.

## Success metrics

| Metric | Result |
| --- | --- |
| Total plays within 12 months | 2.4 million |
| Generated revenue | $80,000+ |
| Platform ranking | Top 1% |
| In-game microtransactions | 2,450+ |
| Positive user ratings | 80%+ |

> **Disclaimer:** This was an early project, and is meant to be a showcase of progression on what an older successful project looked like. There is tooling that did not exist during this time, like [Rojo](https://rojo.space/) for code sync between Roblox Studio and system directories that allow IDE tooling like VSCode. Check the [lessons learnt](#lessons-learnt) section for more details.

## Repository layout

Scripts were exported from Roblox Studio and laid out to follow the Studio Explorer. See [EXPORT_NOTES.md](EXPORT_NOTES.md) for file naming, disabled scripts, and how duplicated scripts were collapsed.

## Lessons learnt

- **No code sync tooling.** All code lived inside Roblox Studio, so there was no version control, no external editor, and no linting. Tools like Rojo now make it possible to keep scripts in a Git repository and work in VSCode.
- **Copy-pasted scripts instead of shared modules.** The place held 782 scripts, but only 204 were unique once copies differing only by literal values were collapsed. For example, each shop and purchase button had its own script with a hard-coded product ID. A single module driven by configuration would have been far easier to maintain.
- **Leftover and disabled code.** Several disabled and test scripts stayed in the live place. Source control and cleaner project structure would have made it safer to remove them.
