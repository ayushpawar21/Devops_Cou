#!/usr/bin/env bash
source "$(dirname "$0")/lib.sh"

title "Demo 05: Galti sudharna (restore, amend, reset, revert)"
newdir undo
git init -q -b main
hidden 'echo "one" > f.txt && git add . && git commit -m "C1"'
hidden 'echo "two" >> f.txt && git commit -am "C2"'
hidden 'echo "three" >> f.txt && git commit -am "C3"'
run "git log --oneline"

section "Part A: Working directory ke change hatana"
run 'echo "junk" >> f.txt'
run "cat f.txt"
run "git restore f.txt"
run "cat f.txt"
warn "restore se jo change hata, wo wapas NAHI aata (recycle bin nahi hai)."
say "Ab staged change ko unstage karte hain:"
run 'echo "junk" >> f.txt'
run "git add f.txt"
run "git status --short"
run "git restore --staged f.txt"
run "git status --short"
say "'M' ab dusre column me hai. Matlab change file me hai par staging se nikal gaya."
run "git restore f.txt"
pause

section "Part B: Last commit fix karna (amend)"
run 'git commit --allow-empty -m "C4 typpo in mesage"'
run 'git commit --amend -m "C4 typo fixed"'
run "git log --oneline"
say "Last commit badal gaya. Uska hash bhi naya ho gaya."
warn "Amend sirf tab karo jab commit push na hua ho."
pause

section "Part C: reset ke 3 modes"
say "Teen alag commit banate hain aur teeno modes alag alag dekhte hain."
say "--- SOFT: commit undo, changes STAGED rehte hain ---"
run 'echo "four" >> f.txt && git commit -am "C5 four"'
run "git reset --soft HEAD~1"
run "git status --short"
run "git log --oneline"
say "C5 gaya, par 'four' staging me hai. Dobara commit kar sakte ho (commit message badalne ke kaam aata hai)."
run 'git commit -m "C5 four"'
pause

say "--- MIXED (default): commit undo, changes FILE me rehte hain, staged nahi ---"
run "git reset --mixed HEAD~1"
run "git status --short"
run "cat f.txt"
say "'four' file me hai par staged nahi."
run 'git commit -am "C5 four"'
pause

say "--- HARD: commit bhi gaya aur file ke change bhi gaye ---"
run "git reset --hard HEAD~1"
run "cat f.txt"
run "git log --oneline"
warn "Hard reset se uncommitted kaam permanently jaata hai. Commit hua kaam reflog se wapas mil sakta hai (Demo 07)."
pause

section "Part D: revert (shared branch ke liye safe)"
run 'echo "bad change" >> f.txt && git commit -am "C6 bad change"'
run "git revert HEAD --no-edit"
run "git log --oneline"
run "cat f.txt"
say "Revert ne ek NAYA commit banaya jo C6 ko cancel karta hai. History me kuch delete nahi hua." \
    "Isliye push ho chuke commit ke liye 'revert' use karte hain, 'reset' nahi."
pause

section "Part E: Untracked files saaf karna"
run "touch junk1.txt junk2.txt"
run "git clean -n"
say "'-n' = dry run. Sirf dikhata hai kya delete hoga."
run "git clean -f"
run "git status --short"

finish
