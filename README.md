# Agent Skills for Engineering

A personal toolkit for building and maintaining software with a coding agent. I want the agent to find the existing business rule before it adds a flag, reproduce a bug before it declares a fix, and explain which caller, field or state transition actually matters.

The skills are independent. Pick one for the job or let your agent select it. Instructions are written in English. The agent answers in your language.

![Six engineering skill names arranged along the fingers of an open hand](assets/ar-skills.webp)

## Pick a skill

| When you ask… | Use | What you should get |
|---|---|---|
| “Redesign the whole app using this screen as the reference.” | [ar-plan](skills/ar-plan/SKILL.md) | The affected journeys, decisions that need your input and examples that define done. |
| “The plan is approved. Build it.” | [ar-implement](skills/ar-implement/SKILL.md) | A complete change verified through the entry points people actually use. |
| “The catalog sometimes takes eight seconds to open after the release. Where is the delay?” | [ar-debug](skills/ar-debug/SKILL.md) | A repeatable input or trace, the first unexpected delay and evidence for the cause. |
| “Can we merge this change to our busiest endpoint?” | [ar-review](skills/ar-review/SKILL.md) | Concrete findings, measured costs where available and any verification still needed. |
| “Where is this rule implemented, and which handler calls it?” | [ar-search](skills/ar-search/SKILL.md) | The definition and call sites in the requested checkout, with file and line references. |
| “Why do these two APIs both return an external ID?” | [ar-explain](skills/ar-explain/SKILL.md) | A worked example tracing what each ID identifies, who assigns it and who consumes it. |
| “Make this release note sound like me and simplify the Russian setup steps.” | [ar-edit](skills/ar-edit/SKILL.md) | An edited draft that keeps the author's voice, technical terms and conditions. |
| “Save the decision so I can resume next week.” | [ar-memory](skills/ar-memory/SKILL.md) | A concise project record with sources, tested state and the next useful action. |
| “What did we agree in these tickets and meeting notes?” | [ar-brief](skills/ar-brief/SKILL.md) | Decisions, unresolved questions and their sources. |
| “Is this feature ready for users?” | [ar-qa](skills/ar-qa/SKILL.md) | Acceptance results, visual mismatches and evidence for the verdict. |
| “Let me try both navigation options.” | [ar-prototype](skills/ar-prototype/SKILL.md) | A disposable experiment answering one decision. |
| “Challenge this plan. Which unresolved decision could change what users get?” | [ar-grill](skills/ar-grill/SKILL.md) | An evidence-led interview and concrete acceptance examples for the decisions reached. |
| “Verify this library behavior, or compare providers and pricing in depth.” | [ar-research](skills/ar-research/SKILL.md) | A sourced answer or decision brief, with versions, assumptions and unresolved questions. |
| “Test the mobile checkout or inspect this request in my signed-in browser.” | [ar-browse](skills/ar-browse/SKILL.md) | Browser actions and runtime evidence. See [OpenChamber browser setup](skills/ar-browse/references/setup.md). |
| “How much faster is the new catalog on the same workload?” | [ar-perf](skills/ar-perf/SKILL.md) | Comparable baseline and candidate measurements, run counts and the variation on each side. |
| “Do these two consumers agree on what this field means?” | [ar-contract](skills/ar-contract/SKILL.md) | A producer-to-consumer trace, compatibility cases and unresolved product decisions. |
| “What should I change after these agent sessions?” | [ar-retro](skills/ar-retro/SKILL.md) | An evidence-backed proposal for a prompt, test or tool change and a way to evaluate it. |

## Install

With Node.js and npx available, install all skills for **OpenChamber / OpenCode** across your projects. Run this on the machine where OpenCode runs:

```sh
npx skills add artromone/agent-skills -a opencode -g --skill '*'
```

For **one project**, run the same command from its root and omit `-g`. For **Codex** use `-a codex`; for **Claude Code** use `-a claude-code`. To install just one skill, replace `'*'` with its name:

```sh
npx skills add artromone/agent-skills -a codex --skill ar-review
```

Preview the collection before installing:

```sh
npx skills add artromone/agent-skills --list
```

Start a new agent session and ask it to use `ar-review` on a change. If your OpenCode configuration restricts skill access, allow the desired `ar-*` IDs. The optional [engineering preferences](instructions/engineering.md) can be added separately to your agent’s standing instructions. See the [skills CLI documentation](https://github.com/vercel-labs/skills) for updates, removal and additional agents.

## Use an editable checkout

Clone the collection somewhere stable:

```sh
git clone https://github.com/artromone/agent-skills.git ~/src/agent-skills
```

For OpenChamber backed by OpenCode, merge the relevant entries into your existing OpenCode configuration. This example uses a personal allowlist. Keep the permissions you already depend on when combining rules:

```json
{
  "skills": ["~/src/agent-skills/skills"],
  "permissions": [
    { "action": "skill", "resource": "*", "effect": "deny" },
    { "action": "skill", "resource": "ar-plan", "effect": "allow" },
    { "action": "skill", "resource": "ar-implement", "effect": "allow" },
    { "action": "skill", "resource": "ar-debug", "effect": "allow" },
    { "action": "skill", "resource": "ar-review", "effect": "allow" },
    { "action": "skill", "resource": "ar-search", "effect": "allow" },
    { "action": "skill", "resource": "ar-explain", "effect": "allow" },
    { "action": "skill", "resource": "ar-edit", "effect": "allow" },
    { "action": "skill", "resource": "ar-memory", "effect": "allow" },
    { "action": "skill", "resource": "ar-brief", "effect": "allow" },
    { "action": "skill", "resource": "ar-qa", "effect": "allow" },
    { "action": "skill", "resource": "ar-prototype", "effect": "allow" },
    { "action": "skill", "resource": "ar-grill", "effect": "allow" },
    { "action": "skill", "resource": "ar-research", "effect": "allow" },
    { "action": "skill", "resource": "ar-browse", "effect": "allow" },
    { "action": "skill", "resource": "ar-perf", "effect": "allow" },
    { "action": "skill", "resource": "ar-contract", "effect": "allow" },
    { "action": "skill", "resource": "ar-retro", "effect": "allow" }
  ]
}
```

Start a session and ask, for example: **“Use ar-plan to investigate this request. Find who depends on the existing behavior and give me one case that would distinguish the proposed solutions.”**

For a task you want to understand before designing a fix, try this opening:

> Walk me through one real case from the ticket. Show what the user sees and where that outcome is determined in the code. Give me a chance to propose a cause, then check my prediction. Save the plan for when I ask.

To use the same style for ordinary conversations, add [Engineering preferences](instructions/engineering.md) to your agent’s standing instructions. Other agents that support `SKILL.md` can load the individual directories under `skills/` through their own discovery mechanism. The skills work with tools already available in the project. Issue trackers, documentation search, profilers and subagents are optional.

Run `python3 maintenance/check.py` after editing to check the catalog, configuration example and local documentation links. The same check runs on pushes and pull requests.

## Where the ideas came from

The initial source review included **Ponytail 5.3.3**, **Matt Pocock’s Skills 1.3.2**, **Superpowers 7.0.2**, **Addy Osmani’s Agent Skills 0.6.19** and four other collections. The [source register](maintenance/sources.md) records the exact commits, versions and practices behind the initial edition. The project examples in the skills generalize lessons from implementation, reviews and debugging.

## Maintain your own edition

Edit the relevant `skills/<name>/SKILL.md` to change when the agent uses it or how it works. Keep general communication preferences in `instructions/engineering.md`. A practical check for an edit is a small example where the old wording led to a poor decision. Record what you expect the agent to observe, run or ask differently.

To check discovery after changing descriptions, use the [Russian selection cases](maintenance/selection-cases.tsv). Give a fresh session only the skill names, descriptions and request column. Ask it to choose one primary skill or `none`, then compare with the expected column. Repeat with the previous catalog in a separate session. For a disagreement, check whether the requested outcome distinguishes the candidates. To test execution, give the selected skill a task with inputs and inspect its actual result.

To see what the community has changed, give an agent the [upstream review prompt](maintenance/review-upstreams.md). It compares pinned commits, looks for evidence behind claims and brings back recommendations for your decision. Local research archives and project notes belong in the ignored `others_skills/` directory.

To have an agent propose a skill from a repeated workflow, load the engineering preferences and point the agent to this checkout (for example via `AR_SKILLS_REPO`). The agent prepares the skill on a local branch for your review. See [Propose a skill](maintenance/propose-skill.md).
