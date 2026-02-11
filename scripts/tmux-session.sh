#!/bin/bash

# tmux Session Manager for iPhone Connection
# Usage: tmux-session.sh [session-name]

SESSION_NAME="${1:-main}"

print_usage() {
    echo "📱 tmux Session Manager for iPhone"
    echo ""
    echo "Usage:"
    echo "  $0                    # Connect to 'main' session"
    echo "  $0 <session-name>     # Connect to named session"
    echo "  $0 list              # List all sessions"
    echo "  $0 kill <session>    # Kill a session"
    echo "  $0 help              # Show this help"
    echo ""
    echo "Examples:"
    echo "  $0                   # Connect to main session"
    echo "  $0 development       # Connect to development session"
    echo "  $0 monitoring        # Connect to monitoring session"
}

case "$1" in
    "help"|"-h"|"--help")
        print_usage
        exit 0
        ;;
    "list"|"ls")
        echo "📋 Active tmux sessions:"
        tmux list-sessions 2>/dev/null || echo "No active sessions"
        exit 0
        ;;
    "kill")
        if [ -z "$2" ]; then
            echo "❌ Please specify session name to kill"
            echo "Usage: $0 kill <session-name>"
            exit 1
        fi
        echo "🗑️  Killing session: $2"
        tmux kill-session -t "$2"
        exit 0
        ;;
esac

# Check if tmux server is running
if ! tmux has-session 2>/dev/null; then
    echo "🚀 Starting new tmux server..."
fi

# Check if the specific session exists
if tmux has-session -t "$SESSION_NAME" 2>/dev/null; then
    echo "🔄 Reconnecting to existing session: $SESSION_NAME"
    tmux attach-session -t "$SESSION_NAME"
else
    echo "✨ Creating new session: $SESSION_NAME"

    # Create new session with useful layout
    tmux new-session -d -s "$SESSION_NAME" -c "$HOME"

    # Set up initial windows based on session name
    case "$SESSION_NAME" in
        "main"|"work")
            tmux rename-window -t "$SESSION_NAME:1" "terminal"
            tmux new-window -t "$SESSION_NAME" -n "projects" -c "$HOME/whiteboard-excalidraw"
            tmux new-window -t "$SESSION_NAME" -n "monitoring" -c "$HOME"
            ;;
        "development"|"dev")
            tmux rename-window -t "$SESSION_NAME:1" "editor"
            tmux new-window -t "$SESSION_NAME" -n "server" -c "$HOME/whiteboard-excalidraw/backend"
            tmux new-window -t "$SESSION_NAME" -n "frontend" -c "$HOME/whiteboard-excalidraw/frontend"
            tmux new-window -t "$SESSION_NAME" -n "logs" -c "$HOME/whiteboard-excalidraw/logs"
            ;;
        *)
            tmux rename-window -t "$SESSION_NAME:1" "main"
            ;;
    esac

    # Go to first window and attach
    tmux select-window -t "$SESSION_NAME:1"
    tmux attach-session -t "$SESSION_NAME"
fi