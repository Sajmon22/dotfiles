#!/usr/bin/env bash

# The ID of the tmux pane where you pressed Ctrl-f
PANE_ID=$1

# Use fd to find files (including hidden, excluding .git, up to 3 folders deep)
result=$(fd --type f --hidden --exclude .git --max-depth 5 . "$HOME" | fzf --expect=ctrl-o --prompt="⚡ Open File > ")

# If the user presses Esc or aborts, exit silently
if [ -z "$result" ]; then
    exit 0
fi

# Extract the key and the file from the fzf output
key=$(sed '1q' <<< "$result")
file=$(sed '1d' <<< "$result")

# Proceed only if a file was actually selected
if [ -n "$file" ]; then
    # Clear any half-typed commands in the original pane
    tmux send-keys -t "$PANE_ID" C-c

    if [ "$key" = "ctrl-o" ]; then
        # Enter was pressed: cd into the file's directory
        dir=$(dirname "$file")
        tmux send-keys -t "$PANE_ID" "cd '$dir' && clear" C-m
    else
        # Ctrl-o was pressed: Open the file in Neovim
        tmux send-keys -t "$PANE_ID" "nvim '$file' && clear" C-m
    fi
fi
