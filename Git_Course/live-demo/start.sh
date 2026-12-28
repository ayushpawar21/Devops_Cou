#!/usr/bin/env bash
# Menu to pick a demo.  Run in Git Bash:  bash live-demo/start.sh
DIR="$(cd "$(dirname "$0")" && pwd)"

while true; do
  echo
  echo "========== Git Live Demo =========="
  echo " 1) Three areas (init, add, commit)"
  echo " 2) Core workflow (diff, add -p, .gitignore, log)"
  echo " 3) Branching and merging"
  echo " 4) Remotes (A and B developers)"
  echo " 5) Undo (restore, amend, reset, revert)"
  echo " 6) Rebase, cherry-pick, stash, tags"
  echo " 7) Conflicts and reflog"
  echo " 8) Advanced (bisect, hook, worktree)"
  echo " q) Quit"
  read -r -p "Choose: " c
  case "$c" in
    1) bash "$DIR/01-three-areas.sh" ;;
    2) bash "$DIR/02-core-workflow.sh" ;;
    3) bash "$DIR/03-branching.sh" ;;
    4) bash "$DIR/04-remotes.sh" ;;
    5) bash "$DIR/05-undo.sh" ;;
    6) bash "$DIR/06-rebase-stash-tags.sh" ;;
    7) bash "$DIR/07-conflicts-reflog.sh" ;;
    8) bash "$DIR/08-advanced.sh" ;;
    q|Q) exit 0 ;;
    *) echo "Invalid choice" ;;
  esac
done
