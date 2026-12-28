#!/usr/bin/env bash
source "$(dirname "$0")/lib.sh"

title "Demo 08: Advanced (bisect, blame, log search, hook, worktree, alias)"
newdir adv
git init -q -b main
hidden 'echo "echo OK" > check.sh && git add . && git commit -m "C0 start"'
for i in 1 2 3 4 5 6; do hidden "echo '# change $i' >> notes.txt && git add . && git commit -m 'C$i'"; done
hidden 'echo "echo BROKEN; exit 1" > check.sh && git commit -am "C7 refactor check script"'
for i in 8 9 10; do hidden "echo '# change $i' >> notes.txt && git add . && git commit -m 'C$i'"; done

section "Part A: git bisect, bug kis commit se aaya?"
say "Project me 11 commits hain. Aaj check.sh toot gayi hai, par pehle chalti thi. Kis commit ne tod di?"
run "git log --oneline"
run "bash check.sh; echo \"exit code = \$?\""
say "Exit code 1 = fail. Manual dhundhne ke bajay bisect (binary search) use karte hain."
run "git bisect start HEAD HEAD~10"
say "HEAD = bad, HEAD~10 (C0) = good. Git beech wale commit par chala gaya. Ab hum test karte hain."
run "git bisect run bash check.sh"
say "Git ne script khud chalayi har step par. Exit 0 = good, non-zero = bad." \
    "11 commits ke liye sirf ~4 steps. 1000 commits ke liye bhi sirf ~10 steps lagte hain."
run "git bisect reset"
pause

section "Part B: blame aur search"
run "git blame check.sh"
say "Har line ke saamne: kis commit ne, kisne, kab likhi. Maqsad blame karna nahi, context aur sahi insaan dhundhna hai."
run 'git log -S"BROKEN" --oneline'
say "'-S' = wo commit dhundo jahan ye text add/remove hua."
run "git shortlog -sn"
pause

section "Part C: Hook (commit se pehle automatic check)"
say "Hook ek script hai jo Git events par chalti hai. Hum 'pre-commit' hook banate hain jo 'TODO_REMOVE' wale commit rok degi."
run "cat > .git/hooks/pre-commit <<'EOF'
#!/bin/sh
if git diff --cached | grep -q 'TODO_REMOVE'; then
  echo 'Commit blocked: remove TODO_REMOVE first'
  exit 1
fi
EOF"
run "chmod +x .git/hooks/pre-commit"
run 'echo "TODO_REMOVE later" > t.txt && git add t.txt'
run 'git commit -m "try commit"'
warn "Commit block ho gaya. Hooks '.git/hooks' me rehte hain, to 'git push' se team ko nahi milte. Team me Husky ya pre-commit tool use hota hai."
run "git restore --staged t.txt && rm t.txt"
pause

section "Part D: Worktree (ek saath do branch)"
say "Urgent hotfix aaya par aapka kaam adhura hai. Stash ke bajay dusra folder le sakte ho."
run "git branch hotfix"
run "git worktree add ../adv-hotfix hotfix"
run "git worktree list"
run "ls .. | head"
say "'adv-hotfix' folder me hotfix branch checkout hai, aur 'adv' me main. Dono ek hi repository share karte hain."
run "git worktree remove ../adv-hotfix"
pause

section "Part E: Alias (chhote shortcut)"
run 'git config alias.lg "log --oneline --graph --decorate --all"'
run "git lg | head -5"
say "Ab 'git lg' likhna kaafi hai. (Demo me alias sirf is repo ke liye hai. Sab jagah ke liye '--global' lagao.)"

finish
