# Rex

[Rex](https://www.superlogical.com/rex) is the terminal and agent workspace. It
replaced WezTerm as the daily terminal and Herdr as the agent workspace.

| Source | Linked to |
| --- | --- |
| `rex/init.lua` | `~/.config/rex/init.lua` |
| `~/Code/rex-summon/lua/rex-summon` | `~/.config/rex/rex-summon` (only when checked out) |

`install.sh` creates both links and runs `rex config check`. Rex reloads the
file with `Cmd+R` or `rex config reload`.

## Keys

| Key | Action |
| --- | --- |
| `Cmd+R`, `Shift+Cmd+R` | Reload the config |
| `Cmd+;` | rex-summon: ask an agent to do something in Rex |
| `Shift+Cmd+;` | rex-summon: show or hide the agent layer |

rex-summon lives in its own repository. `init.lua` loads it with `pcall`, so a
machine without the checkout keeps the rest of the config.

## Editing

Edit `rex/init.lua` here; the link makes the change live. Validate with
`rex config check`. The Lua API reference is
<https://www.superlogical.com/rex/docs/llms-full.txt>.
