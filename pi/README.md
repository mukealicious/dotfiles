# Pi

One everyday environment at `~/.pi/agent`, defaulting to Claude Opus 5.5
through the Claude Code subscription provider (Claude Max), with Fable 5.2 for
the `deep` mode. Native MCP and native codemode are enabled. Use `pi` or `pi-print`; retired
`pi-personal`/`pi-work` wrappers and print aliases have been removed.

## Reading Map

- **Settings/resources:** read [Ownership](#ownership) before changing managed
  resources or native preferences.
- **Connections/credentials:** read [Native MCP and codemode](#native-mcp-and-codemode)
  before changing MCP setup; credentials stay machine-local.
- **Delegation:** read [Continuation and delegation](#continuation-and-delegation);
  orchestration uses Rex panes, not an in-harness subagent tool.
- **Customization/patches:** read [CUSTOMIZATION-AUDIT.md](CUSTOMIZATION-AUDIT.md)
  before changing ownership boundaries, and [patches/README.md](patches/README.md)
  before changing or applying package patches.
- **Legacy work/personal migration:** read [One-time consolidation](#one-time-consolidation)
  only on machines still using those directories; it is not routine setup.

## Setup

Pi itself uses its own updater rather than mise's JS release airlock:

```sh
pi update
ai/install.sh
dot skills
pi/install.sh
```

`dot skills` safely bootstraps or fast-forwards `~/Code/mu-stack`, then runs its
standalone Claude/Codex installer. It does not run unrelated machine updates.
The full `dot` workflow uses the same topic entry point after AI cleanup and
before dependent harness setup. See [safety and recovery](../mu-stack/README.md).

`pi/install.sh` itself only validates the manifest, nonempty skill directory,
and required `SKILL.md` names/descriptions, then selects it through managed
settings. It never fetches, updates, or runs the package installer.

`ai/install.sh` retires only exact old managed skill links. Run it before
`dot skills` during the initial extraction cutover; unrelated links and files
remain untouched. Later skill updates need only `dot skills`.

Requires Pi 0.99.1 or later.

On a new machine, install Pi with:

```sh
mise exec -C ~/.dotfiles -- bun install -g @earendil-works/pi-coding-agent --minimum-release-age=0
```

Launch `pi`, then `/login openai` and choose **Sign in with ChatGPT**. Legacy
Codex tokens cannot be relabeled as native OpenAI tokens. The launcher clears
inherited `OPENAI_API_KEY` and `OPENAI_OP_REF` to prevent accidental API billing.
It runs Pi with mise's Node and child-scoped noninteractive Git editors. Explicit
custom `PI_CODING_AGENT_DIR` values remain supported for isolated experiments;
inherited retired work/personal paths redirect to the unified environment.

Occasional API use does not warrant a second managed installation. Use an
explicit isolated native invocation when needed; never commit credentials.

## Ownership

| Source | Runtime |
|---|---|
| `pi/settings.json` | Writable `~/.pi/agent/settings.json` |
| User model configuration | Writable `~/.pi/agent/models.json`; not created or modified by installation |
| `pi/extensions/modes.ts` | Four fixed capability presets using native model/thinking APIs |
| `pi/extensions/model-restore.ts` | Rechecks provider auth once when startup/resume falls back from the intended model |
| `pi/extensions/`, `pi/themes/`, `pi/prompts/` | Installed resource links |
| `ai/instructions/`, `pi/instructions/` | Generated `.ai-runtime/pi/AGENTS.md` |
| `apple-reminders` and `dotfiles-dev` in `ai/skills/` | Generated `.ai-runtime/pi/skills/` |
| Portable skills in `~/Code/mu-stack/skills/` | Local skills-only package selected in `pi/settings.json` |
| `~/skills/tldraw-offline` | Separate user-managed skill path; unchanged |
| User agents and chains | Runtime-owned `~/.pi/agent/agents/`; no custom roles shipped |
| Machine-local connections | **`~/.pi/agent/mcp.json`**, edited through `/mcp` or CLI |

The installer owns resource selection (`packages`, `skills`, `extensions`,
`prompts`, `themes`, `defaultTools`). Other tracked settings bootstrap missing
keys; existing native `/model` and `/settings` preferences and runtime identity
survive reinstalls. Native compaction/thinking/retry defaults are no longer
repeated in the source baseline; existing explicit choices remain respected.
It does not overwrite an existing `mcp.json` or fast-mode configuration; a fresh
`mcp.json` starts with only the Cloudflare server. OAuth lives in private `auth.json` and `mcp-auth.json`, not
Git. Custom agents and chains remain user-owned.

Skills are shared across work and personal projects. Project-specific guidance
belongs in repository `AGENTS.md` or trusted `.pi/` configuration.

The paired `.dotfiles/.agents/skills` entry and exclusion in `settings.json`
register the managed Codex projection as disabled before native project discovery.
Keep both: a global exclusion alone does not filter auto-discovered project skills
in Pi 0.99.1. This keeps Pi's provider-specific projection authoritative, including
from nested working directories, without disabling other repositories' skills.
The mu-stack package and its global Codex links in `~/.agents/skills/` resolve to
the same canonical skill files. Native Pi deduplicates those real paths; no
broad global-skill exclusion is needed. Isolated native tests cover repository,
nested, and external working directories. The upstream review method lives in
`~/Code/mu-stack/maintenance/upstream-review.md`, not in distributed skills.

## Native MCP and codemode

Use `/mcp` to inspect servers, sign in, reconnect, or change tool exposure.
From a shell:

```sh
pi mcp add mobbin --url https://api.mobbin.com/mcp
pi mcp login mobbin
pi mcp list
```

OAuth credentials are profile-local files. Native credentials are keyed by URL;
two names for the same endpoint do not provide two separate accounts. This
setup chooses Mobbin personal. Reauthorize Linear and Mobbin after migration.

GitHub can follow the active `gh` account without a token in JSON:

```json
{
  "mcpServers": {
    "github": {
      "url": "https://api.githubcopilot.com/mcp/",
      "headers": {
        "Authorization": "!token=$(gh auth token --hostname github.com) && test -n \"$token\" && printf 'Bearer %s' \"$token\""
      }
    }
  }
}
```

Native Pi reads its agent-directory `mcp.json` and trusted project
`.pi/mcp.json`. It does not read `~/.config/mcp/mcp.json` or adapter files.
There is deliberately no ongoing import/merge layer. Native MCP connects
enabled servers at startup. Disable servers you do not want started.

`defaultTools: ["+codemode"]` enables native JavaScript orchestration alongside
normal tools. MCP defaults to codemode exposure; use deferred discovery for
large tool catalogs as needed. Nested calls still go through Pi's tool events.
Codemode is not a sandbox against the tools it is allowed to call.

The adapter's `mcp`, `mcpScript`, server proxy tools, and `/mcp-auth` are retired.
Native MCP does not render interactive MCP Apps; ordinary tool/image results
remain supported. `/mcp` replaces `/mcp-adapter`.

## Models and useful extensions

The startup default is `claude-code/claude-opus-5-5` at `medium` thinking.
Capability modes follow Anthropic's model guidance (Opus 5.5 at `medium` as the
daily driver; raise effort before moving up a model):

| Mode | Provider | Model | Thinking |
|---|---|---|---|
| light | `claude-code` | Claude Sonnet 5.5 | medium |
| default | `claude-code` | Claude Opus 5.5 | medium |
| high | `claude-code` | Claude Opus 5.5 | high |
| deep | `claude-code` | Claude Fable 5.2 | high |

`/mode` or `Ctrl+Shift+M` opens the native selector; `/mode deep` applies a preset.
`Ctrl+Space` cycles light → default → high → deep. The thin `modes.ts` extension
derives the current preset from native model/thinking state and never overrides
startup or resumed selections. Missing models or credentials produce an error
rather than provider fallback.

Fable 5.2 is included on Claude Max (up to 50% of weekly limits); on Pro it
would bill pay-as-you-go usage credits. If the plan drops back to Pro, change
`deep` to `claude-code`/`claude-opus-5-5` at `xhigh`. Use Fable as the planner/orchestrator for major refactors, architecture, and leading
Rex-orchestrated children, with Opus 5.5 as the worker.

**Fallback guard.** Pi decides provider availability from a startup auth check;
for `claude-code` that is `claude auth status`. One failed or slow check makes
startup, `/new`, or resume silently fall back to another provider (previously
Astra). `model-restore.ts` rechecks that provider once on `session_start` and
restores the session's recorded model (or the default model for a new session),
or warns which model is active and why. Explicit `--model`/`--models` wins. If the
warning persists, run `/claude-code-status`.

Pi's native editor replaces Mitsupi's custom editor. Custom mode-border colors,
`/mode store`, project mode overrides and cross-session prompt-history scanning
are retired. Existing `modes.json` files and saved conversations remain untouched;
mode files are no longer read or installed. Native session prompt history remains.

`/fast on|off` is the sole managed priority control for OpenAI models; `/mode` only selects model
and thinking. The fast preference survives model switches; only models in its
configured supported-model list receive `service_tier: "priority"`. Unsupported
models stay unchanged. Priority availability and charges depend on OpenAI and
your account, not just a model's name.

The previous bootstrap-only Astra override can be retired once, without running
installation or consolidation:

```sh
node pi/retire-astra-priority.mjs "$HOME/.pi/agent/models.json"
```

This removes only Astra's `samplingParams.service_tier` when it is `"priority"`,
preserves unrelated model configuration and fast preferences, and saves the exact
original as `models.json.before-fast-only`. It refuses symlinks and backup conflicts.
Restart Pi (or open `/model` and reselect) to discard an already-loaded override.
The installer no longer creates model policy or changes user model files. Deliberate
user overrides can still supersede the toggle; `/fast off` does not erase them.

No theme is set in the baseline: current Pi defaults to `system`, which uses the
terminal palette and follows reported light/dark appearance changes. For existing
installations, select **system** under `/settings` → **Theme** once; reinstalling
preserves saved theme preferences, including the old `gruvbox-dark` selection.
The Gruvbox files remain available only as optional explicit choices. Pi's native footer and `/session` own token/cost
reporting; the legacy Codex quota footer and `/usage` are retired. Native
ChatGPT credentials are not sent to the old Codex quota endpoint, and Pi does
not expose OpenAI subscription quota-window data through its native extension API.

### Claude Code subscription provider

The experimental **pi-claude-code** provider is pinned to upstream commit
`d5b5e04c314d3452d357174d16d10dda34daa2d2` (manifest version 0.1.0).
It uses the installed official `claude` CLI and its existing subscription login;
credentials remain owned by Claude Code. Pi still executes tools and owns history.
It is the default provider and backs three of the four capability modes.

After installation, restart Pi or run `/reload`, then:

1. Run `/claude-code-status` to check readiness. If needed, run
   `claude auth login` in a terminal, not Pi's `/login`.
2. Use `/model` to select **Claude Code Subscription (Experimental)**.

Upstream warns that subscription eligibility and billing may change. Requests
share Claude Code's limits. The usage-credit guard stops after a reported overage
charge; it cannot prevent that first charge. Disable usage credits in Claude's
account settings if plan-only billing is required. We do not enable
`PI_CLAUDE_CODE_ALLOW_USAGE_CREDITS`. API keys are stripped from child processes;
conflicting auth/backend overrides are rejected.

Model discovery sends no conversation or generation request, but permits Claude
Code catalog/feature-flag traffic and telemetry. Set `DISABLE_TELEMETRY=1` to opt
out (possibly reducing the catalog). Conversation workers disable telemetry.

Retained packages:

- **pi-parallel@3.0.0:** unchanged upstream at
  `75d933b86d304c2e7beab25c5429fd497b8cc36f`; direct HTTP `web_search` and
  `web_fetch`. Configure an API key with `/parallel-setup`, or reuse the selected
  organization's existing Parallel CLI auth file. No CLI installation is required.
- **pi-exa:** semantic/code/multilingual search through `exa_search`; private
  `EXA_API_KEY` and `/exa-setup`.
- **@benvargas/pi-openai-fast@1.1.1:** reviewed pinned npm package with a narrow
  policy patch, a native footer-status patch, and a Sol-support patch. The footer uses Pi's
  `ctx.ui.setStatus()` without replacing the native footer: it shows accented
  `⚡ FAST` only while enabled on a configured supported current model, and
  clears the native status otherwise. The preference remains enabled across
  model switches, so switching back to a supported model restores the badge;
  the badge means **priority requested**, not server-confirmed. `/fast status`
  makes that distinction explicit. Existing `active`,
  `persistState` and ordered `supportedModels` are
  preserved. The policy patch honors project trust, isolates alternate agent
  directories, preserves explicit allowlists, surfaces config errors, and does
  not enable priority after a failed save. `/fast off` disables the current
  session even if saving fails. Prefer omitting `supportedModels` from an existing
  fast configuration to follow the installed package's reviewed defaults; toggles
  preserve that omission. Explicit lists remain supported for intentional restrictions.
  New model eligibility then comes from reviewed package updates, not automatic
  provider discovery. Our Sol patch adds `openai/gpt-6.1-sol` to the defaults;
  GPT-6 Luna and legacy `openai-codex/gpt-6.1-sol` remain excluded. Explicit
  lists are never expanded. Apply only Fast patches with `sh pi/install.sh --fast-only`,
  then `/reload`. The [patch notes](patches/README.md#sol-fast-validation) record
  the live comparison and the subscription tier-reporting caveat.
- **pi-emphasis@0.2.0:** unchanged upstream `johnlindquist/pi-emphasis` pinned at
  `f884b736c489944ee778ab951c7f78580f137b02`. Display-only: renders `[[Word]]`
  status pills, label icons and colored bold in assistant replies; stored, copied
  and exported Markdown is unchanged. Colors come from the active Pi theme (the
  `system` default follows the terminal's Gruvbox palette), so no local color
  fork is carried. Icons need Nerd Font symbols: Rex bundles Symbols Nerd Font
  and WezTerm ships them as a fallback behind Berkeley Mono. In the TUI only, it
  adds a ~1,500-token `reply_style` prompt section; set `PI_EMPHASIS_GUIDANCE=0`
  to keep rendering without it, or `PI_EMPHASIS_PILL_ICONS=0` and
  `PI_EMPHASIS_ROUND_CAPS=0` for plain chips.
- **Cloudflare skills:** official `cloudflare/skills` pinned at
  `5108325ecceabc899c761e07aa617b09c02445ee`; six core skills only (cloudflare,
  cf-cli, wrangler, workers-best-practices, durable-objects, agents-sdk) to keep
  non-Cloudflare sessions light. Add niche skills per project with
  `npx skills add cloudflare/skills --skill <name>`. Claude Code gets the
  Cloudflare MCP from `claude/install.sh`; Codex uses its own
  `cloudflare@openai-curated` plugin. Do not also install these globally with
  `npx skills --global`: Codex reads `~/.agents/skills` and would load duplicates.
- **mitsupi:** retired. `mitsuhiko/agent-stuff` is no longer installed or
  selected, including its former skills (apple-mail, commit, github,
  google-workspace, pi-share, sentry, summarize, uv). An existing checkout under
  `~/.pi/agent/git/` and todo history are left untouched. The Mermaid skill
  remains as the frozen snapshot `~/Code/mu-stack/skills/mermaid/`.

Request code reviews directly. Independent review uses a Rex-orchestrated child
when delegation is requested; there is no custom review prompt, agent, skill, PR checkout, or
automatic fix loop. `/answer`,
`/btw`, `/loop`, the UV bash override and whimsical indicator are not loaded.
Native bash plus shared `uv` instructions replace interception; this is policy,
not sandbox enforcement. Unreferenced local Python shims were removed.

Exa retains its full structured-result API adapter. Parallel follows upstream's
narrower contract: Turbo search, bounded text results, and visible partial-fetch
errors. `deep_research`, `batch_enrich`, Basic/Advanced search, extra filters and
Parallel's former full structured-result contract are intentionally retired.
Researchers synthesize evidence from the three remaining web tools; there is no
compatibility wrapper, CLI polling lifecycle or automatic CLI download. Existing
CLI installations and credentials are left untouched.

Native `edit` owns file edits: use `edits[]` for disjoint replacements in one
file, each matched against the original content. Separate files require separate
calls; there is no cross-file transaction, `multi`, or Codex patch interface.
Mitsupi's edit override and `/context` are disabled. Use the native footer and
`/session` for usage and startup diagnostics for loaded resources; automatic
loaded-skill highlighting is retired.

Local `notify.ts` sends an OSC 777 desktop notification when a TUI turn settles.

## Continuation and delegation

Use native `/compact`, `/tree`, `/fork` and session resume for conversation
continuity, and codemode to compose ordinary tool calls.

Delegation runs through Rex; the Pi instruction appendix
(`pi/instructions/appendix.md`, Delegation) owns the pattern. Claude Code and
the ChatGPT/Codex apps keep their built-in agents.

`pi-subagents` is retired: the vendored package, its dependency check, skill,
tests and watchlist entry are removed. Runtime `subagents.*` keys in
`~/.pi/agent/settings.json`, `~/.pi/agent/extensions/subagent/` and old run
artifacts are user data and are left untouched. The custom `/handoff` tools were
retired earlier; existing handoff documents remain historical data.

## One-time consolidation

For installations that still have work/personal directories:

```sh
node pi/migrate-to-native.mjs
ai/install.sh
pi/install.sh
```

Run this separately on each machine; do not sync credentials or combine machine
histories. Stop running Pi sessions before switching that machine, and keep the
old directories for manual recovery. This is a one-time cutover, not ongoing
compatibility with work/personal profiles.

The migration builds a new directory before activating it. It copies histories,
custom resources, and native `models.json`/`keybindings.json` files unchanged.
Different model/keybinding files stop the migration for a manual choice rather
than inventing a merge policy. It converts machine/shared and profile MCP
definitions (both adapter and native `mcp.json`), selects Mobbin personal, and
refuses conflicting preserved files or unsupported adapter options. It preserves other provider credentials but does not copy
legacy Codex tokens or activate stored OpenAI API keys. Project trust is asked
again rather than unioning historical approvals. Custom prompts are included.
Runtime preferences and fast configuration use personal > work > old agent
precedence, falling back when absent; managed resource selectors come from source.
Retired Codex provider/model pairs do not override the native startup defaults.

The previous agent directory is renamed to `agent.before-native-<timestamp>`;
work/personal originals remain untouched. A marker makes reruns a no-op. Active
old sessions continue writing their original files: close them normally and
resume their explicit original path if newer messages are needed. Do not delete
old histories while handoff links or active sessions reference them. When resuming
legacy history, explicitly select the new provider if its old model is restored:
`pi --session PATH --model openai/gpt-6-astra`.

Rollback: close unified Pi sessions, move the new agent directory aside, restore
the saved agent directory, and revert the tracked consolidation changes. Old
profiles remain launchable through Pi's raw binary with an explicit agent dir.

## Native-first customization review

See [CUSTOMIZATION-AUDIT.md](CUSTOMIZATION-AUDIT.md) for the current ownership
contract, retained customizations and validation limits. The accumulated migration
receipts and superseded proposals are in its linked historical archive.

## Validation

```sh
sh pi/test-launch.sh
sh pi/test-install.sh
node --test pi/test-migrate.mjs
sh ai/test-install.sh
sh ai/test-skill-doctor.sh
node ai/test-design-skill.mjs
npm --prefix pi install --package-lock=false --ignore-scripts
npm --prefix pi run typecheck
NODE="$(mise which -C "$PWD" node)"
PI_OFFLINE=1 "$NODE" --experimental-strip-types --test pi/test-native-*.mjs pi/test-external-skills.mjs pi/extensions/tests/*.test.ts
PI_OFFLINE=1 "$NODE" --experimental-strip-types --test pi/packages/pi-exa/test/*.mjs pi/test-upstream-parallel.mjs
```

The external skill, design, and watchlist checks use `~/Code/mu-stack` by
default; set `MU_STACK_DIR` to validate another checkout. Native discovery tests
use disposable homes, not live installers. They preserve portable provenance,
resource, and manual-invocation assertions after extraction.

`dot doctor` checks local projections, canonical Claude/Codex links, the mu-stack
manifest and skill entry points, Pi selection, and exact stale dotfiles links. It does not install or
sync portable skills. MCP connectivity and browser OAuth
are separate checks: run `pi mcp list` and sign in through `/mcp`. No installer
starts a model request or copies OAuth tokens between providers.
