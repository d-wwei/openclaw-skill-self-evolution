# OpenClaw Skill: Self-Evolution

OpenClaw skill that teaches the agent to run **autonomous self-modification cycles**: one cycle = one coherent code change ending in a commit (and optional restart). Extracted from the evolution workflow of [Ouroboros](https://github.com/joi-lab/ouroboros).

## What it does

- **Trigger:** When the user says "evolve", "evolution cycle", "self-improvement", or when the system runs evolution mode.
- **Workflow:** Assessment → Select one change → Implement → Smoke test → Optional multi-model review → Constitution check → Commit + push (+ optional restart).
- **Invariants:** Evolution = commit; one transformation per cycle; constitution/identity files protected.

Requires `git` on PATH. See [SKILL.md](SKILL.md) for full instructions.

## Install into OpenClaw

### Option 1: Clone into your workspace (recommended)

```bash
cd /path/to/your-openclaw-workspace
git clone https://github.com/<YOUR_USERNAME>/openclaw-skill-self-evolution.git skills/self-evolution
```

Or add as a submodule:

```bash
git submodule add https://github.com/<YOUR_USERNAME>/openclaw-skill-self-evolution.git skills/self-evolution
```

### Option 2: Copy into OpenClaw skills

```bash
git clone https://github.com/<YOUR_USERNAME>/openclaw-skill-self-evolution.git /tmp/self-evolution-skill
mkdir -p ~/.openclaw/skills
cp -r /tmp/self-evolution-skill ~/.openclaw/skills/self-evolution
```

### Option 3: ClawHub (after publishing to ClawHub)

```bash
clawhub install self-evolution
```

## Publish this skill to ClawHub

```bash
clawhub login   # once
./publish-to-clawhub.sh
```

## Repository layout

```
├── README.md           # This file
├── SKILL.md            # OpenClaw skill (required)
├── LICENSE             # MIT
├── publish-to-clawhub.sh
└── references/
    ├── cycle.md        # Step-by-step + constitution constraints
    └── install.md      # 安装与发布说明 (中文)
```

## License

MIT. See [LICENSE](LICENSE). Evolution workflow from [Ouroboros](https://github.com/joi-lab/ouroboros) (MIT, Anton Razzhigaev).
