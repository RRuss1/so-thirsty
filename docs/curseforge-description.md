# So Thirsty

**See when a healer is low on mana, so the tank waits before the next pull.** A lightweight addon for World of Warcraft: Forever.

It is silent. It never posts to chat or plays a sound on its own. It only shows things, and only out of combat.

> **Beta.** Built and running on Forever, still being tested in groups. Please report anything odd on GitHub.

---

## Five ways to see it

Each one is a single switch. Use any mix.

| Indicator | What you see | Default |
|---|---|---|
| **Mana bar** | The healer's own mana bar on their party or raid frame turns yellow, orange, then red | on |
| **Pips** | Dots on the healer's frame: one below 50%, two below 30%, three below 10% | on |
| **Flask** | A flask on your screen for each healer that drains with their mana. A **simple view** swaps the flasks for plain bars side by side, handy in raids | on |
| **Banner** | Five seconds after a fight, a line naming each low healer, in their level color (with their mana percent where the game allows it) | on |
| **Screen glow** | A soft haze on the edges of your screen as a healer runs dry, royal blue or a color you pick | off |

- A healer who is **drinking** shows dimmed, with a drink mark (or stays bright, if you prefer that as a "wait" signal).
- Everything hides **in combat**, and in battlegrounds and arenas.
- The flask, banner and screen glow work even with **party frames hidden**.
- The three levels (50 / 30 / 10% to start) and their colors are yours to set, with a color-blind safe preset.

## Louder "wait" signals (optional, all off to start)

For groups where the tank pulls before the healer is ready:

- **A drinking healer stays bright** instead of dimming, with a big drink mark, and the banner says who is drinking.
- **Mark myself:** the drink macro puts a raid marker over the healer's head and the ready macro takes it off. The whole group sees it, **with or without the addon**.
- **Ground marker:** the drink macro can also drop a ground marker where the healer sits.
- **Out-of-range mark:** a small boot icon on a healer's flask when they are out of your range.

## The drink button

Healers get one small button, shown only while their role is Healer and they are in a group.

- **Left-click** tells the group you need a drink, for example: `[Thirsty] Lira Stone is low on mana. Drinking now, hold the pull.`
- **Right-click** says you are ready.

It is the only thing that ever posts to chat, and only when you click it: one line per click, 15 seconds apart, at most 3 lines per 5 minutes, never in combat. You can write your own lines, put them on an action bar with `/sot macro`, or bind keys under **Key Bindings > AddOns**.

## Good to know

- **Forever hides mana numbers from addons.** So Thirsty shows mana as color and fill, drawn by the game itself. It never reads the number, which is why there are no automatic chat warnings.
- **Each player who wants the indicators needs the addon.** They are drawn on your own screen.
- **Healers are found by role.** Right-click the healer's portrait > **Set Role** > Healer. No role set, nothing shows.
- Works with the game's own party and raid frames. ElvUI, Cell, Grid2 and VuhDo are planned.
- No libraries, no background polling, nothing sent anywhere.

## Getting started

1. Install, log in, and type `/sot` (or left-click the minimap button).
2. Press **Preview on screen** to see every indicator where it really sits and drag the flask and banner where you want them.
3. Press **Save**.

## Commands

`/sot` or `/thirsty`. Right-click the minimap button for the same list as a menu.

| Command | Does |
|---|---|
| `/sot` | Open the options window |
| `/sot status` | Healers being watched |
| `/sot on` / `off` | Turn it on or off |
| `/sot levels 50 30 10` | Set the three levels |
| `/sot bar` / `pips` / `flask` / `banner` / `glow` | Switch one indicator on or off |
| `/sot drink` / `ready` | Same as clicking the drink button |
| `/sot macro` | Make action-bar macros for the two chat lines |
| `/sot test` | Play the preview (nothing is posted) |
| `/sot help` | Command list |

---

Free and open source: [github.com/RRuss1/so-thirsty](https://github.com/RRuss1/so-thirsty). Bug reports and ideas are welcome there.
