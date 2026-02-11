# tmux Mac Setup

Portable tmux configuration for macOS with a session manager and shell aliases, designed for remote access from a phone or another machine over SSH.

## How It Works

### The Problem

When you SSH into a Mac and run a long-running command (a build, a server, a download), closing the SSH connection kills the command. You have to stay connected the entire time.

### The Solution: tmux

[tmux](https://github.com/tmux/tmux) is a terminal multiplexer. It runs a **server** process on your Mac that hosts **sessions**. Each session contains one or more terminal windows that persist independently of your SSH connection.

The core workflow is **attach / do work / detach**:

```
You (phone/laptop)              Your Mac
      |                            |
      |--- SSH connect ----------->|
      |--- attach to session ----->|  tmux session running
      |                            |  (your commands live here)
      |    ... do work ...         |
      |                            |
      |--- detach (Ctrl-A d) ----->|  session keeps running
      |--- SSH disconnect -------->|  commands keep running
      |                            |
      |    ... hours later ...     |
      |                            |
      |--- SSH connect ----------->|
      |--- attach to session ----->|  pick up right where you left off
```

Even if your SSH connection drops unexpectedly, the tmux session survives. Your commands continue running on the Mac.

### What This Repo Provides

This setup has three components:

**1. `.tmux.conf` — tmux configuration**

Customizes tmux for comfortable use, especially over mobile terminals:

- Prefix key changed from `Ctrl-B` to `Ctrl-A` (easier to reach on phone keyboards)
- Mouse support enabled (tap to select panes, scroll to browse output)
- Vi-style keybindings for copy mode and pane navigation
- Clean, minimal status bar at the top showing session name, window index, and time
- `|` and `-` for intuitive horizontal/vertical splits
- `h/j/k/l` for vim-style pane navigation
- `Ctrl-A r` to reload config without restarting

**2. `scripts/tmux-session.sh` — session manager**

A script that manages named sessions with pre-configured window layouts:

```
tmux-session.sh              # attach to (or create) "main" session
tmux-session.sh development  # attach to (or create) "development" session
tmux-session.sh list         # list all active sessions
tmux-session.sh kill <name>  # kill a session
tmux-session.sh help         # show help
```

When creating a new session, it sets up windows based on the session name:

| Session | Windows |
|---------|---------|
| `main` / `work` | terminal, projects, monitoring |
| `development` / `dev` | editor, server, frontend, logs |
| anything else | single "main" window |

If the session already exists, it simply reattaches — no duplicate sessions.

**3. `zshrc-tmux.sh` — shell aliases**

Short aliases added to `~/.zshrc` for quick access:

| Alias | Expands To | What It Does |
|-------|-----------|--------------|
| `t` | `~/scripts/tmux-session.sh` | Attach to / create "main" session |
| `tmain` | `~/scripts/tmux-session.sh main` | Same as `t` |
| `tdev` | `~/scripts/tmux-session.sh development` | Development session with project windows |
| `tmon` | `~/scripts/tmux-session.sh monitoring` | Monitoring session |
| `tls` | `tmux list-sessions` | List all active sessions |
| `ta` | `tmux attach` | Attach to the most recent session |
| `td` | `tmux detach` | Detach from current session |

When connecting via SSH, a welcome message is displayed with available commands.

## Installation

### Prerequisites

- macOS with [Homebrew](https://brew.sh) installed
- zsh (default shell on macOS)

### Install

```bash
git clone https://github.com/GeorgeZhiXu/tmux-mac-setup.git ~/tmux-mac-setup
cd ~/tmux-mac-setup
bash install.sh
source ~/.zshrc
```

The installer does four things:

1. **Installs tmux** via Homebrew (skipped if already installed)
2. **Symlinks `.tmux.conf`** to `~/.tmux.conf` (backs up any existing file)
3. **Symlinks `tmux-session.sh`** to `~/scripts/tmux-session.sh` (backs up any existing file)
4. **Appends aliases** to `~/.zshrc` (skipped if already present)

Because it uses symlinks, future changes pulled with `git pull` take effect immediately without re-running the installer.

### Verify

```bash
t        # should create and attach to a "main" tmux session
# press Ctrl-A d to detach
tls      # should show the "main" session still running
```

## Key Bindings Reference

All keybindings use the prefix `Ctrl-A` (press `Ctrl-A` first, then the key).

| Key | Action |
|-----|--------|
| `d` | Detach from session |
| `r` | Reload `.tmux.conf` |
| `\|` | Split pane horizontally |
| `-` | Split pane vertically |
| `h` / `j` / `k` / `l` | Navigate panes (left / down / up / right) |
| `H` / `J` / `K` / `L` | Resize panes (repeatable) |
| `1`-`9` | Switch to window by number |
| `c` | Create new window |
| `n` / `p` | Next / previous window |

Mouse support is enabled — you can click to select panes and scroll to browse output.

## Uninstall

```bash
rm ~/.tmux.conf
rm ~/scripts/tmux-session.sh
```

Then remove the block between `# >>> tmux-mac-setup >>>` and `# <<< tmux-mac-setup <<<` from `~/.zshrc`.
