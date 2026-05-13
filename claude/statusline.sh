#!/usr/bin/env bash
# Claude Code status line script
# Receives JSON via stdin with session/model/context info

input=$(cat)

# --- Extract fields ---
model=$(echo "$input" | jq -r '.model.display_name // "Unknown Model"')
cwd=$(echo "$input" | jq -r '.workspace.current_dir // .cwd // ""')
used_pct=$(echo "$input" | jq -r '.context_window.used_percentage // empty')
session_name=$(echo "$input" | jq -r '.session_name // empty')
effort=$(echo "$input" | jq -r '.effort.level // empty')
vim_mode=$(echo "$input" | jq -r '.vim.mode // empty')
five_hr=$(echo "$input" | jq -r '.rate_limits.five_hour.used_percentage // empty')
git_worktree=$(echo "$input" | jq -r '.workspace.git_worktree // empty')

# --- ANSI color helpers (dim palette suits status bar) ---
RESET='\033[0m'
BOLD='\033[1m'
DIM='\033[2m'
CYAN='\033[36m'
GREEN='\033[32m'
YELLOW='\033[33m'
RED='\033[31m'
BLUE='\033[34m'
MAGENTA='\033[35m'
WHITE='\033[37m'

# --- Build parts ---
parts=()

# Model name
parts+=("$(printf "${CYAN}${BOLD}%s${RESET}" "$model")")

# Effort level (only when not default/empty)
if [ -n "$effort" ] && [ "$effort" != "high" ]; then
  parts+=("$(printf "${MAGENTA}effort:${BOLD}%s${RESET}" "$effort")")
fi

# Vim mode (only when vim mode is active)
if [ -n "$vim_mode" ]; then
  parts+=("$(printf "${YELLOW}[%s]${RESET}" "$vim_mode")")
fi

# Rate limit (5-hour window, only when present)
if [ -n "$five_hr" ]; then
  five_int=$(printf "%.0f" "$five_hr")
  if [ "$five_int" -ge 80 ]; then
    rl_color="$RED"
  elif [ "$five_int" -ge 50 ]; then
    rl_color="$YELLOW"
  else
    rl_color="$GREEN"
  fi
  parts+=("$(printf "5h:${rl_color}%d%%${RESET}" "$five_int")")
fi

# Context window usage
if [ -n "$used_pct" ]; then
  used_int=$(printf "%.0f" "$used_pct")
  if [ "$used_int" -ge 80 ]; then
    color="$RED"
  elif [ "$used_int" -ge 50 ]; then
    color="$YELLOW"
  else
    color="$GREEN"
  fi
  parts+=("$(printf "ctx:${color}%d%%${RESET}" "$used_int")")
fi

# Working directory (basename only to keep it short)
if [ -n "$cwd" ]; then
  dir=$(basename "$cwd")
  parts+=("$(printf "${BLUE}%s${RESET}" "$dir")")
fi

# Git worktree
if [ -n "$git_worktree" ]; then
  parts+=("$(printf "${GREEN}worktree:%s${RESET}" "$git_worktree")")
fi

# Session name (if set via /rename)
if [ -n "$session_name" ]; then
  parts+=("$(printf "${WHITE}[%s]${RESET}" "$session_name")")
fi

# --- Join parts with a separator ---
sep="$(printf " ${DIM}|${RESET} ")"
output=""
for part in "${parts[@]}"; do
  if [ -z "$output" ]; then
    output="$part"
  else
    output="$output$sep$part"
  fi
done

printf "%b" "$output"
