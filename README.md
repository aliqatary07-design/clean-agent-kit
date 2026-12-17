# clean-agent-kit

A lean, modular setup for AI coding agents built around progressive skill loading, strict verification, and zero-bloat defaults.

## Architecture: 3-Tier Progressive Loading

1. **Global Rules (`templates/GEMINI.md`)** — Compact baseline rules loaded on every session (context efficiency, execution contract, git discipline, and skill-loading triggers).
2. **Modular Skills (`skills/<name>/SKILL.md`)** — 17 focused, domain-specific playbooks. Only the 1-2 skills relevant to the active task are loaded on demand.
3. **Project Rules (`templates/AGENTS.md`, `templates/project-rules.md`)** — Repo-local instructions for stack conventions, commands, and architectural boundaries.

### Token Efficiency

Progressive loading keeps the always-on baseline around **~1.6K tokens** instead of **~7K+ tokens** if all 17 skill bodies were loaded upfront into every prompt.

## Included Skills (17)

### Core Engineering (9)

| Skill | Purpose |
| --- | --- |
| `anti-overengineering` | Enforces YAGNI, minimal scoped diffs, and rejects unrequested abstractions. |
| `anti-sycophancy` | Requires verifying APIs/types against installed packages and reporting issues directly. |
| `context-mode` | Prevents context bloat by searching before reading and summarizing long outputs. |
| `task-planning` | Outlines a short, scoped plan before multi-file or architectural changes. |
| `spec-and-tdd` | Drives brief mini-specs and Red-Green-Refactor TDD for testable business logic. |
| `systematic-debugging` | Root-cause-first debugging instead of trial-and-error patching. |
| `verification-and-testing` | Requires real lint, typecheck, build, and test execution before completion. |
| `api-and-security-check` | Checklist for auth/RBAC, input validation, query safety, and data handling. |
| `pre-commit-review` | Pre-commit diff audit for bugs, debug logs, secrets, and missing edge cases. |

### UI & Design (2)

| Skill | Purpose |
| --- | --- |
| `editorial-web-ui` | Typography, layout, accessibility, and copywriting playbook for Web/React UI. |
| `flutter-android-ui-design` | Material 3 rules, touch targets, overflow prevention, and mandatory UI states. |

### Stack & Platform (6)

| Skill | Purpose |
| --- | --- |
| `go-backend` | Idiomatic Go error handling, small interfaces, goroutine safety, and SQL performance. |
| `rust-systems` | Safe Rust ownership, explicit error handling, async safety, and clippy hygiene. |
| `flutter-clean-architecture` | Layered Flutter/Dart architecture, `const` widgets, and state separation. |
| `vercel-react` | React and Next.js Server Component, bundle size, and Vercel best practices. |
| `cloudflare-workers` | Workers/Pages bindings, runtime limits, caching, and security patterns. |
| `seo-geo` | Technical SEO, canonicals, sitemaps, JSON-LD, and answer-engine readiness. |

## Quick Install

### Windows (PowerShell)

```powershell
git clone https://github.com/aliqatary07-design/clean-agent-kit.git
cd clean-agent-kit
.\install.ps1
```

Install specific groups or include `GEMINI.md`:

```powershell
.\install.ps1 -Groups core,web -InstallGeminiMd
```

### macOS / Linux (Bash)

```bash
git clone https://github.com/aliqatary07-design/clean-agent-kit.git
cd clean-agent-kit
chmod +x install.sh
./install.sh
```

Install specific groups or include `GEMINI.md`:

```bash
./install.sh --groups core,go,rust --install-gemini
```

Available groups: `all`, `core`, `web`, `flutter`, `go`, `rust`. Both installers automatically back up any existing `~/.gemini/GEMINI.md` and matching skill folders into `~/.gemini/backups/<timestamp>/` before copying.

### Manual Copy

1. Copy `skills/*` into `~/.gemini/config/skills/`.
2. Optionally copy `templates/GEMINI.md` to `~/.gemini/GEMINI.md`.

## Customization & Cross-Tool Usage

- **`templates/GEMINI.md`**: Set your preferred reply language, toggle the zero-emoji default, and adjust global git or verification rules.
- **`templates/AGENTS.md` & `templates/project-rules.md`**: Copy into a project root, replace `MyApp` with your project name, and fill in your stack commands.
- **Cursor / Claude Code**: Each `skills/<name>/SKILL.md` is plain Markdown with YAML frontmatter (`name`, `description`). You can reference them from `.cursor/rules/` or `CLAUDE.md` by pointing to the same progressive-loading pattern.

## Credits & Inspiration

Inspired by community agent-rule and skill patterns from:
- `VoltAgent/awesome-agent-skills`
- `PatrickJS/awesome-cursorrules`
- `anthropics/frontend-design`
- `obra/superpowers`

## License

MIT — see [LICENSE](LICENSE).
