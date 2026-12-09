# Claude skills

My skills for [Claude](https://claude.ai). A skill is a folder with a `SKILL.md` file of instructions that Claude loads when a task matches it.

## Skills

| Skill | What it does |
|---|---|
| [interactive-reading-session](skills/interactive-reading-session/) | Guided, interactive reading of an academic paper in under 30 minutes, on one reader page. |

Each skill's folder has its own README with install and usage steps.

## Install a skill (short version)
1. Download the skill's zip from [`dist/`](dist/).
2. In Claude, go to **Customize > Skills**, click **+**, then **Create skill > Upload a skill**, and choose the zip.

Code execution must be turned on (**Settings > Capabilities**).

## Repo layout
```
skills/<skill-name>/      the skill: SKILL.md, README.md, and any extra files
dist/<skill-name>.zip     ready-to-upload package
scripts/package.sh        rebuilds the zips in dist/
```

## Updating a skill
Edit the files in `skills/<skill-name>/`, then run:

```bash
./scripts/package.sh
```

Commit both the changed skill and the new zip. The script leaves out personal files such as `reader-log.md`.
