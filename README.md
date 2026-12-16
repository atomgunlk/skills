# atomgun-skills

Battle-tested [agent skills](https://agentskills.io) for real engineering workflows — git worktree discipline, end-to-end task implementation, PR review/fix loops, the sharp edges of editing Jira/Confluence through an agent, and reclaiming a dev Mac's disk.

Skills are grouped by category — `engineering/` for the workflow skills, `maintenance/` for machine upkeep. Every skill is a plain `SKILL.md` (+ optional `scripts/` and agent-prompt templates), so they work with any skill-aware runtime: Claude Code, Kiro, or any agent that can read a markdown file and run shell commands. Paths inside each skill are written relative to the skill's own directory — no hardcoded home paths.

## Skills

| Skill | Use when | Bundled |
|---|---|---|
| [use-worktree](skills/engineering/use-worktree/SKILL.md) | Creating git worktrees — sibling layout, safe teardown, stale-registration cleanup | `create-worktree.sh` |
| [implement-task](skills/engineering/implement-task/SKILL.md) | Implementing a task end-to-end: Jira/plan/prompt → brainstorm → TDD in a worktree → review-fix loop → PR | 2 read-only agent templates |
| [implement-task-using-codex](skills/engineering/implement-task-using-codex/SKILL.md) | Running `implement-task` with Codex as the implementer (via the `codex@openai-codex` plugin) while the controller plans, checks every diff, and commits. User-invoked | — |
| [pr-review-inline](skills/engineering/pr-review-inline/SKILL.md) | Reviewing a GitHub PR and posting findings as inline line comments (never a summary) with a per-finding selection gate | anchor-verifier contract |
| [review-fix-loop](skills/engineering/review-fix-loop/SKILL.md) | Running review-and-fix rounds before a push or merge — every round reviews the whole branch diff, and any edit after the clean round needs one more round | — |
| [fix-pr-mantra](skills/engineering/fix-pr-mantra/SKILL.md) | Addressing PR review comments — every comment gets a verdict, nothing is edited before the plan is approved | ledger-builder contract |
| [clean-my-mac](skills/maintenance/clean-my-mac/SKILL.md) | Reclaiming macOS disk space — measure and reconcile first, tool-native cleans, container VM trim, orphaned app data | `CONTAINERS.md` |

Seven of them compose: `implement-task` drives `use-worktree` for isolation and a review loop before its PR, and `implement-task-using-codex` runs that same flow with Codex writing the code; `fix-pr-mantra` closes the loop after review; `pr-review-inline` is the reviewer's side of the same table. `review-fix-loop` is the review loop on its own, for work that did not start from `implement-task`. `clean-my-mac` stands alone — it depends on nothing and nothing depends on it.

> **Dependencies:** `pr-review-inline` and `implement-task` require `use-worktree` (its bundled script does all worktree creation), and `pr-review-inline` also reads an agent template from `implement-task`. `implement-task-using-codex` requires `implement-task` plus the [Codex plugin for Claude Code](https://github.com/openai/codex-plugin-cc). The plugin install brings all nine; for manual installs, install those together.

## Install

### Claude Code (plugin)

```
/plugin marketplace add atomgunlk/skills
/plugin install atomgun
```

#### Turn on auto-update

Auto-update is off by default for this marketplace. Turn it on once:

1. Run `/plugin` and open the **Marketplaces** tab.
2. Select `atomgun-skills` and turn on auto-update.

Or add this to `~/.claude/settings.json`. It adds the marketplace, enables the plugin, and turns on auto-update:

```json
{
  "extraKnownMarketplaces": {
    "atomgun-skills": {
      "source": { "source": "github", "repo": "atomgunlk/skills" },
      "autoUpdate": true
    }
  },
  "enabledPlugins": {
    "atomgun@atomgun-skills": true
  }
}
```

Claude Code checks for a new version after a session starts. When you see `Plugin updated`, run `/reload-plugins` or start a new session.

To update by hand:

```sh
claude plugin update atomgun@atomgun-skills
```

### Claude Code (manual, stays in sync with your clone)

```sh
git clone --branch v1.1.0 --depth 1 https://github.com/atomgunlk/skills.git
cd skills
ln -s "$PWD/skills/<category>/<skill-name>" ~/.claude/skills/<skill-name>
```

### Kiro

```sh
cp -R skills/<category>/<skill-name> ~/.kiro/skills/<skill-name>
```

### Codex / Cursor / other agents

Copy the skill directory anywhere your agent can read, and reference it from your instructions file (`AGENTS.md`, rules, etc.):

```markdown
When working with git worktrees, read and follow <path>/use-worktree/SKILL.md.
```

Scripts resolve relative to the skill directory, so any location works.

## Personalize

Skills that touch company systems (`pr-review-inline`, and the Atlassian pair) start with a **`## Personalize`** section — a small table of placeholders (your Jira site, ticket-key regex, `gh` wrapper, review voice) with the author's real setup shown as a worked example. Replace the example column with your values before first use; everything else is generic.

## How these were built

Each skill came out of real production use, then a verification pass: shell scripts are live-tested (contract: result on stdout, diagnostics on stderr), inter-file contracts are cross-checked, and MCP parameter names are validated against live tool schemas. The authoring approach follows the TDD-for-documentation methodology from [obra/superpowers](https://github.com/obra/superpowers) (`writing-skills`).

## License

[MIT](LICENSE)
