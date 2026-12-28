#!/usr/bin/env bash
source "$(dirname "$0")/lib.sh"

title "Demo 07: Merge conflict aur Reflog (safety net)"
newdir conflict
git init -q -b main
hidden 'printf "title=Shop\ncolor=blue\nlang=en\n" > config.txt'
hidden 'git add . && git commit -m "Add config"'

section "Part A: Conflict banana"
say "Do developers ek hi line badal denge: color=blue ko ek red karega, dusra green."
run "git switch -c feature/red"
run "sed -i 's/color=blue/color=red/' config.txt"
run 'git commit -am "Change color to red"'
run "git switch main"
run "sed -i 's/color=blue/color=green/' config.txt"
run 'git commit -am "Change color to green"'
run "git merge feature/red"
warn "CONFLICT! Ye error nahi hai. Git bol raha hai 'dono ne same line badli hai, tum batao kaun sahi hai'."
pause

section "Part B: Conflict padhna aur solve karna"
run "git status"
say "'both modified: config.txt' = isi file me dikkat hai."
run "cat config.txt"
say "<<<<<<< HEAD se ======= tak: aapka (main) version." \
    "======= se >>>>>>> tak: aane wale branch (feature/red) ka version." \
    "Aapko final code likhna hai aur ye 3 marker lines (<<<, ===, >>>) hata dene hain."
say "Hum 'red' rakhte hain. Demo me file ko seedha likh rahe hain, asli kaam me editor/VS Code me karte hain."
run 'printf "title=Shop\ncolor=red\nlang=en\n" > config.txt'
run "cat config.txt"
run "git add config.txt"
say "'git add' ka matlab: 'is file ka conflict solve ho gaya'."
run 'git commit -m "Merge feature/red, keep red"'
graph
pause

section "Part C: Merge abort"
say "Dusra conflict banate hain aur is baar bich me hi cancel karenge."
hidden "git switch -c feature/hindi"
hidden "sed -i 's/lang=en/lang=hi/' config.txt && git commit -am 'Hindi'"
hidden "git switch main"
hidden "sed -i 's/lang=en/lang=fr/' config.txt && git commit -am 'French'"
run "git merge feature/hindi"
run "git merge --abort"
run "git status"
say "Abort karte hi sab kuch merge se pehle jaisa. Kuch nahi bigda. Confused ho to hamesha abort karo."
pause

section "Part D: Rebase me conflict"
run "git switch feature/hindi"
run "git rebase main"
say "Rebase commit ko ek ek karke dobara lagata hai, isliye wahi conflict yahan bhi aata hai."
run 'printf "title=Shop\ncolor=red\nlang=hi\n" > config.txt'
run "git add config.txt"
run "git rebase --continue"
graph
warn "Rebase ke conflict me 'HEAD' aur 'incoming' ka matlab ulta lagta hai. Label par nahi, code padh ke decide karo."
pause

section "Part E: Reflog, kho gaya kaam wapas lana"
run "git switch main"
run 'echo "important work" > work.txt && git add . && git commit -m "Important work"'
run "ls"
run "git reset --hard HEAD~1"
run "ls"
warn "work.txt gayab! Commit bhi gaya. Lagta hai sab khatam, par..."
run "git reflog -5"
say "Reflog har baar ka record rakhta hai ki HEAD kahan-kahan gaya. 'Important work' wala commit abhi bhi yahan hai."
run "git reset --hard HEAD@{1}"
run "ls"
say "work.txt wapas aa gayi!"
pause

section "Part F: Delete hui branch wapas lana"
run "git switch -c temp"
run 'echo t > t.txt && git add . && git commit -m "temp work"'
run "git switch main"
run "git branch -D temp"
run "git reflog -4"
hidden 'H=$(git reflog | grep "temp work" | head -1 | cut -d" " -f1); echo "$H" > /tmp/hash.txt'
run 'git branch recovered $(git reflog | grep "temp work" | head -1 | cut -d" " -f1)'
run "git log --oneline recovered -2"
say "Branch delete hone ke baad bhi commit reflog me hai, aur hum use naya naam dekar wapas le aaye."
warn "Reflog sirf aapke laptop par hota hai aur kuch mahine baad purani entries hat jaati hain."

finish
