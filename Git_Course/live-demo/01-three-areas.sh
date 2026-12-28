#!/usr/bin/env bash
source "$(dirname "$0")/lib.sh"

title "Demo 01: Git ke 3 areas (Working Directory, Staging, Repository)"
newdir areas

section "Part A: Repository banana"
say "Git ko kisi bhi folder me chalane ke liye pehle 'git init' karna padta hai." \
    "Ye folder ke andar ek hidden folder '.git' banata hai. Poori history wahi store hoti hai."
run "git init -b main"
run "ls -a"
say "'.git' dikh raha hai. Isko delete kar diya to saari history gayi. Kabhi mat delete karna."
run "ls .git"
say "HEAD = abhi aap kis branch par ho. objects = saare commits/files yahin store hote hain."
run "cat .git/HEAD"
pause

section "Part B: File ka safar (Untracked -> Staged -> Committed)"
run "git status"
say "Abhi folder khali hai, isliye 'nothing to commit'."
run 'echo "hello" > a.txt'
run "git status"
say "a.txt 'Untracked' hai. Matlab file folder me hai (Working Directory), par Git use track nahi kar raha."
run "git add a.txt"
run "git status"
say "Ab 'Changes to be committed'. File Staging Area me aa gayi." \
    "Staging area ek 'tokri' hai. Aap decide karte ho ki agle commit me kaun si files jayengi."
run 'git commit -m "Add a.txt"'
run "git status"
say "'working tree clean' = Working Directory, Staging aur Repository teeno same hain."
pause

section "Part C: File badalne par kya hota hai"
run 'echo "second line" >> a.txt'
run "git status"
say "Ab 'modified' (red). Git ko pata hai file badli hai par abhi staged nahi hai."
run "git diff"
say "'git diff' = Working Directory vs Staging. '+' wali line nayi add hui hai."
run "git add a.txt"
run "git diff"
say "Ab khali aaya, kyunki change staging me chala gaya."
run "git diff --staged"
say "'git diff --staged' = Staging vs last commit. Commit se pehle yahi check karte hain ki kya jaane wala hai."
run 'git commit -m "Add second line"'
pause

section "Part D: Commit ke andar kya hota hai"
run "git log --oneline"
run "git cat-file -p HEAD"
say "Commit me: tree (snapshot ka pointer), parent (pichla commit), author, message." \
    "Git diff nahi, poore folder ka SNAPSHOT save karta hai."
run "git cat-file -p HEAD:a.txt"
say "Ye wahi file hai jo us commit me save hui thi."

finish
