## Agent skills

### Issue tracker

Issues and specs live in GitHub Issues (`jaypee-solutions/jp-permissions`, via `gh`). See `docs/agents/issue-tracker.md`.

### Triage labels

Default vocabulary: `needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context: root `GLOSSARY.md` plus `docs/adr/`. See `docs/agents/domain.md`.

### Testing

Before starting wp-env or running integration/E2E tests, read `docs/agents/testing.md`.

## Automation

`just` lists the recipes for lint, tests, E2E, wp-env, version bumps and releases (`just release-start`, `just release-publish`); use them instead of retyping the underlying commands.

## Delegating

Before delegating implementation to another agent, give it `docs/agents/implementer.md`.

## WordPress core

Before writing code against WordPress core APIs (mail, admin-post, post types, the block editor, REST), read `docs/agents/wordpress-facts.md`.
