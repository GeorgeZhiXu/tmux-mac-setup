# iPhone tmux shortcuts
alias t='~/scripts/tmux-session.sh'
alias tls='tmux list-sessions'
alias ta='tmux attach'
alias td='tmux detach'

# Quick session shortcuts
alias tmain='~/scripts/tmux-session.sh main'
alias tdev='~/scripts/tmux-session.sh development'
alias tmon='~/scripts/tmux-session.sh monitoring'

# Welcome message for SSH connections
if [ -n "$SSH_CLIENT" ] || [ -n "$SSH_TTY" ]; then
    echo "📱 Welcome to Mac Mini! Quick commands:"
    echo "  t        - Connect to main session"
    echo "  tdev     - Development session"
    echo "  tmon     - Monitoring session"
    echo "  tls      - List sessions"
    echo "  ~/scripts/tmux-session.sh help - Full help"
    echo ""
fi
