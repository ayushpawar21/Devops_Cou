#!/usr/bin/env bash
source "$(dirname "$0")/lib.sh"

title "Demo 03: Branching aur Merging"
newdir branches
git init -q -b main
hidden 'echo "v1" > app.txt && git add . && git commit -m "C1 initial"'
hidden 'echo "v2" >> app.txt && git commit -am "C2 second"'

section "Part A: Branch ek pointer hai"
run "git log --oneline --decorate"
say "HEAD -> main. 'main' ek naam hai jo latest commit (C2) ko point karta hai."
run "git branch feature/login"
run "git log --oneline --decorate"
say "Ab 2 naam same commit par hain. Kuch copy NAHI hua. Isliye Git me branch banana turant hota hai."
run "cat .git/refs/heads/feature/login"
run "git rev-parse HEAD"
say "Branch ki file me sirf ek commit hash hai. Dono hash same hain, proof mil gaya."
pause

section "Part B: Branch par kaam"
run "git switch feature/login"
run 'echo "login code" > login.txt'
run "git add ."
run 'git commit -m "F1 add login"'
run 'echo "validation" >> login.txt'
run 'git commit -am "F2 add validation"'
graph
say "feature/login aage nikal gayi, main wahin ruki hai."
run "ls"
run "git switch main"
run "ls"
say "login.txt gayab! Git ne aapka folder us branch ke hisaab se badal diya." \
    "Wapas feature/login par jaoge to file laut aayegi."
pause

section "Part C: Fast-forward merge"
run "git merge feature/login"
say "'Fast-forward' likha aaya. Main me koi naya commit nahi tha, isliye Git ne sirf pointer aage khiska diya." \
    "Koi merge commit nahi bana."
graph
pause

section "Part D: 3-way merge (dono branch aage badhi hon)"
run "git switch -c feature/cart"
run 'echo "cart" > cart.txt && git add . && git commit -m "C-cart add cart"'
run "git switch main"
run 'echo "hotfix" > hotfix.txt && git add . && git commit -m "M-hotfix on main"'
graph
say "Ab main aur feature/cart DONO ke paas alag commits hain. Raste alag ho gaye (diverged)."
run 'git merge feature/cart -m "Merge feature/cart"'
graph
say "Hira (diamond) shape bani. Merge commit ke 2 parents hain, ek main ka aur ek feature ka."
pause

section "Part E: Squash merge (GitHub ke 'Squash and merge' jaisa)"
run "git switch -c feature/x"
run 'echo x1 > x.txt && git add . && git commit -m "x1" && echo x2 >> x.txt && git commit -am "x2"'
run "git switch main"
run "git merge --squash feature/x"
run 'git commit -m "Add x feature (squashed)"'
run "git log --oneline -3"
say "feature/x ke 2 commits main par 1 commit ban gaye. Messy history saaf rehti hai."
pause

section "Part F: Cleanup"
run "git branch --merged"
run "git branch -d feature/login feature/cart"
warn "'-d' tabhi delete karta hai jab branch merge ho chuki ho. '-D' zabardasti delete karta hai (kaam khoh sakta hai)."
run "git branch"
say "feature/x ko -d se delete karoge to Git mana karega, kyunki squash me asli commits main me nahi hain. Try karo: git branch -d feature/x"

finish
