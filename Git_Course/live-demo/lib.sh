#!/usr/bin/env bash
# Helper library for the live Git demos.
# Every demo script does:  source "$(dirname "$0")/lib.sh"

AUTO="${AUTO:-0}"                       # AUTO=1 -> no pauses (for a quick dry-run)
SANDBOX="${SANDBOX_ROOT:-$HOME/git-live-demo}"

mkdir -p "$SANDBOX"

# Isolated git settings: your real ~/.gitconfig is never touched or used.
export GIT_CONFIG_GLOBAL="$SANDBOX/.demo-gitconfig"
export GIT_CONFIG_NOSYSTEM=1
export GIT_PAGER=cat
export GIT_EDITOR=true                  # editors auto-accept (merge / rebase messages)
export GIT_AUTHOR_NAME="Demo Dev"
export GIT_AUTHOR_EMAIL="demo@example.com"
export GIT_COMMITTER_NAME="Demo Dev"
export GIT_COMMITTER_EMAIL="demo@example.com"
git config --file "$GIT_CONFIG_GLOBAL" user.name "Demo Dev"
git config --file "$GIT_CONFIG_GLOBAL" user.email "demo@example.com"
git config --file "$GIT_CONFIG_GLOBAL" init.defaultBranch main
git config --file "$GIT_CONFIG_GLOBAL" pull.rebase false
git config --file "$GIT_CONFIG_GLOBAL" core.autocrlf false
git config --file "$GIT_CONFIG_GLOBAL" advice.detachedHead false
git config --file "$GIT_CONFIG_GLOBAL" protocol.file.allow always

C_RESET=$'\e[0m'; C_CYAN=$'\e[1;36m'; C_GREEN=$'\e[0;32m'
C_YELLOW=$'\e[1;33m'; C_RED=$'\e[0;31m'; C_GRAY=$'\e[0;90m'

# Big heading of a demo
title() {
  printf "\n%s============================================================%s\n" "$C_CYAN" "$C_RESET"
  printf "%s  %s%s\n" "$C_CYAN" "$1" "$C_RESET"
  printf "%s============================================================%s\n" "$C_CYAN" "$C_RESET"
}

# Sub heading (Part A, Part B ...)
section() {
  printf "\n%s------- %s -------%s\n" "$C_CYAN" "$1" "$C_RESET"
}

# Explanation text (Hinglish). Each argument is one line.
say() {
  printf "\n"
  for line in "$@"; do printf "%s  [SAMJHO] %s%s\n" "$C_GREEN" "$line" "$C_RESET"; done
}

# Warning / important rule
warn() {
  printf "\n"
  for line in "$@"; do printf "%s  [DHYAN DO] %s%s\n" "$C_RED" "$line" "$C_RESET"; done
}

wait_key() {
  if [ "$AUTO" != "1" ]; then
    read -r -p "${C_GRAY}   (Enter dabao command chalane ke liye...)${C_RESET}" _
  fi
}

# Pause so you can read the explanation before moving on
pause() {
  if [ "$AUTO" != "1" ]; then
    read -r -p "${C_GRAY}   (Enter dabao aage badhne ke liye...)${C_RESET}" _
  fi
}

# Show a command, wait for Enter, run it, show output
run() {
  printf "\n%s\$ %s%s\n" "$C_YELLOW" "$1" "$C_RESET"
  wait_key
  eval "$1"
  return 0
}

# Run a command WITHOUT showing it (boring setup steps)
hidden() {
  eval "$1" >/dev/null 2>&1
  return 0
}

# Handy: show the commit graph
graph() {
  run "git log --oneline --graph --decorate --all"
}

# Create a fresh empty folder inside the sandbox and cd into it
newdir() {
  local target="$SANDBOX/$1"
  case "$target" in
    "$SANDBOX"/*) rm -rf "$target" ;;   # only ever deletes inside the sandbox
  esac
  mkdir -p "$target"
  cd "$target" || exit 1
  printf "%s  Folder: %s%s\n" "$C_GRAY" "$target" "$C_RESET"
}

finish() {
  printf "\n%s>>> Demo complete. Practice folder: %s%s\n" "$C_CYAN" "$PWD" "$C_RESET"
  printf "%s>>> Aap yahan jaake khud explore kar sakte ho (git log, git status ...).%s\n\n" "$C_CYAN" "$C_RESET"
}
