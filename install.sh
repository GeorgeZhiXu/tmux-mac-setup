#!/bin/bash
set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "=== tmux Mac Setup Installer ==="
echo ""

# 1. Install tmux via Homebrew if not present
if ! command -v tmux &>/dev/null; then
    echo "[1/4] Installing tmux via Homebrew..."
    if ! command -v brew &>/dev/null; then
        echo "Error: Homebrew is not installed. Install it first:"
        echo '  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"'
        exit 1
    fi
    brew install tmux
else
    echo "[1/4] tmux already installed ($(tmux -V))"
fi

# 2. Symlink .tmux.conf
echo "[2/4] Installing .tmux.conf..."
if [ -f "$HOME/.tmux.conf" ] && [ ! -L "$HOME/.tmux.conf" ]; then
    echo "  Backing up existing .tmux.conf to .tmux.conf.bak"
    mv "$HOME/.tmux.conf" "$HOME/.tmux.conf.bak"
fi
ln -sf "$SCRIPT_DIR/.tmux.conf" "$HOME/.tmux.conf"
echo "  Linked ~/.tmux.conf -> $SCRIPT_DIR/.tmux.conf"

# 3. Install session manager script
echo "[3/4] Installing tmux-session.sh..."
mkdir -p "$HOME/scripts"
if [ -f "$HOME/scripts/tmux-session.sh" ] && [ ! -L "$HOME/scripts/tmux-session.sh" ]; then
    echo "  Backing up existing tmux-session.sh to tmux-session.sh.bak"
    mv "$HOME/scripts/tmux-session.sh" "$HOME/scripts/tmux-session.sh.bak"
fi
ln -sf "$SCRIPT_DIR/scripts/tmux-session.sh" "$HOME/scripts/tmux-session.sh"
chmod +x "$HOME/scripts/tmux-session.sh"
echo "  Linked ~/scripts/tmux-session.sh -> $SCRIPT_DIR/scripts/tmux-session.sh"

# 4. Add shell aliases to .zshrc (if not already present)
echo "[4/4] Configuring shell aliases..."
MARKER="# >>> tmux-mac-setup >>>"
if grep -qF "$MARKER" "$HOME/.zshrc" 2>/dev/null; then
    echo "  Shell aliases already present in .zshrc, skipping"
else
    echo "" >> "$HOME/.zshrc"
    echo "$MARKER" >> "$HOME/.zshrc"
    cat "$SCRIPT_DIR/zshrc-tmux.sh" >> "$HOME/.zshrc"
    echo "# <<< tmux-mac-setup <<<" >> "$HOME/.zshrc"
    echo "  Added tmux aliases to ~/.zshrc"
fi

echo ""
echo "=== Done! ==="
echo "Run 'source ~/.zshrc' or open a new terminal to use the aliases."
echo "Then type 't' to start your first tmux session."
