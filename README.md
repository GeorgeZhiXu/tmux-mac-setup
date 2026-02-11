# tmux Mac Setup

Portable tmux configuration for macOS with session management and iPhone-friendly shortcuts.

## Quick Start

```bash
git clone https://github.com/GeorgeZhiXu/tmux-mac-setup.git ~/tmux-mac-setup
cd ~/tmux-mac-setup
bash install.sh
source ~/.zshrc
```

## What's Included

| File | Purpose |
|------|---------|
| `.tmux.conf` | tmux config — prefix `Ctrl-A`, mouse on, vi keys, clean status bar |
| `scripts/tmux-session.sh` | Session manager — create/attach named sessions with pre-configured windows |
| `zshrc-tmux.sh` | Shell aliases and SSH welcome message |
| `install.sh` | One-command installer (installs tmux, symlinks configs, adds aliases) |

## Usage

| Command | Action |
|---------|--------|
| `t` | Attach to (or create) the `main` session |
| `tdev` | Attach to (or create) the `development` session |
| `tmon` | Attach to (or create) the `monitoring` session |
| `tls` | List active sessions |
| `ta` | Attach to last session |
| `td` | Detach from current session |
| `Ctrl-A d` | Detach (tmux keybinding) |

## Workflow

1. SSH into your Mac
2. Run `t` to attach to a tmux session
3. Start long-running commands
4. Detach with `Ctrl-A d` or close the SSH connection
5. SSH back in later, run `t` again — you're right where you left off
