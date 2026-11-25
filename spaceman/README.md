# Spaceman

[Spaceman](https://github.com/anomalyco/spaceman) is the tiling window manager. It replaced
AeroSpace (removed 2026-11-24; config is in git history under `aerospace/`).

`install.sh` links `config.toml` to `~/Library/Application Support/Spaceman/config.toml`.
Schema: <https://github.com/anomalyco/spaceman/blob/dev/docs/configuration.md>.

## Editing

Edit either side; both end up in `spaceman/config.toml`:

| Where | What happens |
|---|---|
| `spaceman/config.toml` | Spaceman reloads rules, workspaces, and settings through the link |
| Spaceman Settings | 0.3.3 replaces the link with a plain file; `dot doctor` warns |

After a Settings edit, run `spaceman/install.sh`. It validates the saved file, copies it
into the repository, and relinks. If the repository copy also has uncommitted edits, it
stops and asks for a manual merge.

Settings rewrites the whole file and drops comments, so keep notes here, not in
`config.toml`. Validate with `spaceman config-check spaceman/config.toml`.

## Layout

- Named workspaces A–Z except H/J/K/L (focus keys) are enabled on the main display.
- Rules route Rex → R, Teams → T, Slack → S, Outlook → O.
- Built-in shortcuts match the old AeroSpace bindings: Option+1..0, Option+Shift+1..0,
  Option+H/J/K/L, Option+Shift+H/J/K/L, Option+/, Option+-/=, Option+Tab, Option+Shift+Tab.
- Named workspace F takes Option+Shift+F, so Fullscreen Layout is `spaceman ctl fullscreen`.

## Waiting on a stable release

Present on the dev branch (2026-11-24) but rejected by 0.3.3:

```toml
[settings]
mouse_follows_focus = "display"   # AeroSpace move-mouse monitor-lazy-center

[settings.gaps]                   # AeroSpace used 10 everywhere
inner = 10
top = 10
bottom = 10
left = 10
right = 10

[shortcuts.bindings]
"alt+shift+enter" = "fullscreen"
```
