#!/usr/bin/env bash

# The ID of the tmux pane where you pressed Alt-d
PANE_ID=$1

# Use fd to find directories (including hidden, excluding .git, up to 3 folders deep)
dir=$(fd --type d --hidden --exclude .git --max-depth 5 . $HOME | fzf --prompt="📂 cd > ")

# Proceed only if a directory was actually selected
if [ -n "$dir" ]; then
    # Clear any half-typed commands in the original pane
    tmux send-keys -t "$PANE_ID" C-c
    
    # CD into the directory and clear the screen
    tmux send-keys -t "$PANE_ID" "cd '$dir' && clear" C-m
fi
