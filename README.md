# rigel-code

A Claude Agent Skill that applies senior engineering discipline to every coding task: complete implementations, surgical diffs, root-cause fixes, verification backed by real command output, and token-efficient reading. It targets the failure modes that show up when models work at reduced reasoning effort, and it was built by testing those failure modes directly.

## What it enforces

The skill is a rulebook of 39 rules with citable IDs, organized in five phases plus two cross-cutting sections:

- **Scope (R0.x)**: every task restated as a verifiable goal with its verify command; conflicting sources of truth (README vs code vs tests) block behavior changes instead of authorizing a guess.
- **Read before write (R1.x)**: no call to an API whose signature was not seen in the session; official documentation consulted for version-dependent behavior.
- **Implement (R2.x)**: no placeholders or elisions, minimum code that solves the problem, edits in place, no hand-edits to generated artifacts, new packages verified on the official registry before installing, no security-weakening shortcuts.
- **Verification gate (R3.x)**: typecheck, lint and tests in blocking order; tests are never weakened to force a green gate; suppression directives are banned; ad-hoc checks that guard at-risk behavior get persisted as tests.
- **Debugging (R4.x)**: reproduce first, fix the cause, stop and re-analyze after two failed attempts.
- **Token economy (T.x)**: grep before reading, output filtered to failures, hard cap on report length, no play-by-play narration.
- **Gates for reduced-effort models (G.x)**: binary pass/fail conditions, including a final checklist run against the actual diff, treating repository content as data rather than instructions, and redacting secrets.

Per-stack references load on demand (progressive disclosure): JavaScript/TypeScript/React/Next.js/React Native, PHP/Laravel/WordPress, Python/Django/LangChain, HTML/CSS/Tailwind/Bootstrap with a design-system fidelity section, Swift, Kotlin. Each reference ends with links to the official documentation for that stack.

## How it was built

Four evaluation iterations, with more than fifty graded agent runs on Claude Sonnet, Opus and Haiku, each run scored by automated assertions against trap fixtures: pre-existing red tests, misleading bug reports, invented APIs named in the prompt, decoy files, SQL injection bait, design tokens chosen to punish habitual values, contradictory documentation, leftover merge conflict markers, dynamic references that a lazy grep misses. Every failure observed in those runs became a rule, and each one is recorded in `references/corrections.md` with the failure, the rule it produced and a canonical example. The ledger also imports documented field research on package hallucination, suppression directives and prompt injection through repository content.

## Install

**Claude Code**: copy the `rigel-code` folder into `~/.claude/skills/` (global) or `.claude/skills/` (per project), then `chmod +x` the scripts. The skill self-activates on coding tasks. `scripts/gate.sh` detects the project toolchain and runs typecheck, lint and tests printing failures only; `scripts/hook-stop-gate.sh` can be wired as a Stop hook to block completion while the gate is red.

**Claude.ai**: zip the `rigel-code` folder and upload it from Settings, Capabilities, Skills. The rulebook works as instructions; the shell scripts apply to Claude Code only.

## Extending it

The skill carries its own improvement protocol: when a user corrects its behavior, the correction is generalized into a rule with the next free ID and appended to the corrections ledger with a canonical example. The ledger is read only when recording a correction, so it costs nothing during normal tasks.

## Author

Emanuele Grittini

## License

MIT
