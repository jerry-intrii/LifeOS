# LifeOS

A Docker-based development environment with Claude Code, Happy CLI, Python (uv), and Node.js (pnpm).

## Features

- Rocky Linux 9 base
- Python 3.11 + uv
- Node.js 20 LTS + pnpm
- Claude Code CLI
- Happy CLI (mobile remote control)
- Persistent workspace with SSH keys, configs, and cache

## Quick Start

```bash
# Clone the repo
git clone https://github.com/YOUR_USERNAME/LifeOS.git
cd LifeOS

# Run setup (builds container + adds alias)
chmod +x setup.sh
./setup.sh

# Reload shell config
source ~/.zshrc  # or ~/.bashrc

# Enter the container
lifeos
```

## First Run

On first run, an SSH key is automatically generated. Add it to GitHub:

1. Copy the displayed public key
2. Go to https://github.com/settings/keys
3. Click **New SSH key** and paste

Or view later:
```bash
lifeos
cat ~/.ssh/id_ed25519.pub
```

## Directory Structure

```
LifeOS/
├── Dockerfile
├── docker-compose.yml
├── entrypoint.sh
├── setup.sh
└── workspace/           # Persistent data (git-ignored)
    ├── projects/        # Your projects
    ├── .claude/         # Claude Code config
    ├── .happy-coder/    # Happy CLI config
    ├── .ssh/            # SSH keys
    ├── .gitconfig       # Git config
    └── .cache/          # pnpm & uv cache
```

## Usage

```bash
# Enter container
lifeos

# Use Claude Code
claude

# Use Happy (mobile remote)
happy

# Python with uv
uv venv
uv pip install requests

# Node.js with pnpm
pnpm init
pnpm add express
```

## Container Management

```bash
# Stop container
docker compose -f ~/LifeOS/docker-compose.yml down

# Restart container
docker compose -f ~/LifeOS/docker-compose.yml restart

# Rebuild after Dockerfile changes
docker compose -f ~/LifeOS/docker-compose.yml up -d --build

# View logs
docker compose -f ~/LifeOS/docker-compose.yml logs -f
```

## License

MIT
