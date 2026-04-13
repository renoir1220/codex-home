# codex-home

Personal Codex home configuration for non-official skills on Windows.

## Agent Instructions

If you are an AI agent setting up this machine, follow these rules exactly:

1. Treat this repo as the source of truth for non-official Codex skills.
2. Do not install or manage Codex official built-in skills here.
3. Do not install or manage OpenAI curated skills here.
4. Do not vendor third-party skill contents into this repo.
5. Keep each third-party skill pack in its own upstream git checkout.
6. Recreate the active skill directories using Windows junctions, not copied folders.
7. When updating this setup, edit `config/skills.json`, run the appropriate wrapper script, verify the result, then commit this repo.
8. If setting up a new machine, clone this repo first, then run `scripts/bootstrap-machine.ps1`, then restart Codex.

For this repo, the only managed third-party skill packs are:

- `superpowers` from `obra/superpowers`
- `impeccable` from `pbakaus/impeccable`
- `vercel-react-best-practices` from `koesnuj/vercel-react-best-practices`

Preferred setup procedure for an AI agent:

```powershell
git clone <codex-home-repo-url> E:\Code\codex-home
powershell -ExecutionPolicy Bypass -File E:\Code\codex-home\scripts\bootstrap-machine.ps1
```

After the script completes, restart Codex so skill discovery refreshes.

For an existing machine where this repo is already present, prefer:

```powershell
powershell -ExecutionPolicy Bypass -File E:\Code\codex-home\scripts\update-machine.ps1
```

If only the managed junctions need to be rebuilt, prefer:

```powershell
powershell -ExecutionPolicy Bypass -File E:\Code\codex-home\scripts\refresh-links.ps1
```

## Overview

This repo is the source of truth for which third-party skills I use across machines. It does not vendor those skills into this repo. Instead, it stores:

- which upstream repos to use
- where each repo should be cloned locally
- which directories should be exposed to Codex as active skills
- a sync script that clones, updates, and recreates the required junctions
- thin wrapper scripts so humans and AI can run the right action with one command

The goal is:

- one small Git repo to maintain
- reproducible setup on any new computer
- easy upstream updates without forking or hand-editing third-party skills

## Scope

This repo manages only my non-official skills:

- `superpowers` from `obra/superpowers`
- `impeccable` from `pbakaus/impeccable`
- `vercel-react-best-practices` from `koesnuj/vercel-react-best-practices`

It intentionally does not manage:

- Codex built-in skills
- OpenAI curated skills already installed through Codex tooling

## How It Works

The manifest in [config/skills.json](E:/Code/codex-home/config/skills.json) declares the upstream repos and active links.

The core sync script is [scripts/sync-skills.ps1](E:/Code/codex-home/scripts/sync-skills.ps1).

The main entrypoints are:

- [scripts/bootstrap-machine.ps1](E:/Code/codex-home/scripts/bootstrap-machine.ps1) - first-time setup on a new machine
- [scripts/update-machine.ps1](E:/Code/codex-home/scripts/update-machine.ps1) - pull this repo, then sync skills
- [scripts/refresh-links.ps1](E:/Code/codex-home/scripts/refresh-links.ps1) - rebuild junctions only
- [scripts/sync-skills.ps1](E:/Code/codex-home/scripts/sync-skills.ps1) - low-level sync primitive

The core sync script:

1. clones a repo if it is missing
2. runs `git fetch` + `git pull --ff-only` if it already exists
3. recreates the managed junctions that expose those skills to Codex

This means the real source code for each skill pack stays in its own git checkout, and `codex-home` only manages the wiring.

## Current Managed Layout

### Repositories

- `C:\Users\ldy\.codex\superpowers`
- `C:\Users\ldy\.codex\vendor\impeccable`
- `C:\Users\ldy\.codex\skills\vercel-react-best-practices`

### Active junctions

- `C:\Users\ldy\.agents\skills\superpowers` -> `C:\Users\ldy\.codex\superpowers\skills`
- `C:\Users\ldy\.codex\skills\impeccable` -> `C:\Users\ldy\.codex\vendor\impeccable\.codex\skills\impeccable`
- `C:\Users\ldy\.codex\skills\shape` -> `...\.codex\skills\shape`
- `C:\Users\ldy\.codex\skills\layout` -> `...\.codex\skills\layout`
- `C:\Users\ldy\.codex\skills\adapt` -> `...\.codex\skills\adapt`
- `C:\Users\ldy\.codex\skills\animate` -> `...\.codex\skills\animate`
- `C:\Users\ldy\.codex\skills\audit` -> `...\.codex\skills\audit`
- `C:\Users\ldy\.codex\skills\bolder` -> `...\.codex\skills\bolder`
- `C:\Users\ldy\.codex\skills\clarify` -> `...\.codex\skills\clarify`
- `C:\Users\ldy\.codex\skills\colorize` -> `...\.codex\skills\colorize`
- `C:\Users\ldy\.codex\skills\critique` -> `...\.codex\skills\critique`
- `C:\Users\ldy\.codex\skills\delight` -> `...\.codex\skills\delight`
- `C:\Users\ldy\.codex\skills\distill` -> `...\.codex\skills\distill`
- `C:\Users\ldy\.codex\skills\harden` -> `...\.codex\skills\harden`
- `C:\Users\ldy\.codex\skills\optimize` -> `...\.codex\skills\optimize`
- `C:\Users\ldy\.codex\skills\overdrive` -> `...\.codex\skills\overdrive`
- `C:\Users\ldy\.codex\skills\polish` -> `...\.codex\skills\polish`
- `C:\Users\ldy\.codex\skills\quieter` -> `...\.codex\skills\quieter`
- `C:\Users\ldy\.codex\skills\typeset` -> `...\.codex\skills\typeset`

## Setup On A New Computer

### Prerequisites

- Windows
- `git` on PATH
- Codex already installed at least once so `~/.codex` exists

### First-time setup

```powershell
git clone <your-codex-home-repo-url> E:\Code\codex-home
powershell -ExecutionPolicy Bypass -File E:\Code\codex-home\scripts\bootstrap-machine.ps1
```

Then restart Codex.

### Updating an existing machine

```powershell
powershell -ExecutionPolicy Bypass -File E:\Code\codex-home\scripts\update-machine.ps1
```

Then restart Codex if skills changed.

## Daily Maintenance

If upstream repos changed and I want this machine refreshed:

```powershell
powershell -ExecutionPolicy Bypass -File E:\Code\codex-home\scripts\update-machine.ps1
```

If I only want to recreate links without fetching upstream changes:

```powershell
powershell -ExecutionPolicy Bypass -File E:\Code\codex-home\scripts\refresh-links.ps1
```

## Adding Or Removing Skills

When changing this setup:

1. Edit [config/skills.json](E:/Code/codex-home/config/skills.json)
2. Run the appropriate wrapper script locally
3. Confirm Codex sees the intended skills
4. Commit and push this repo

For new skill packs, prefer this rule:

- clone upstream as its own git repo
- expose it through junctions
- do not copy third-party skill contents into `codex-home`
- do not hand-edit upstream skill files unless there is no alternative

## Upstream Repos

- `https://github.com/obra/superpowers.git`
- `https://github.com/pbakaus/impeccable.git`
- `https://github.com/koesnuj/vercel-react-best-practices.git`

## Notes

- This setup is Windows-first and uses directory junctions via `mklink /J`.
- Managed targets are treated as owned by this repo. If the sync script manages a target, it may remove and recreate it.
- The script is intended to fail fast on git or link errors.
- Restart Codex after syncing so skill discovery refreshes.

## Publish This Repo

Once a remote exists, use:

```powershell
git -C E:\Code\codex-home add .
git -C E:\Code\codex-home commit -m "Add codex-home skill sync config"
git -C E:\Code\codex-home push -u origin main
```
