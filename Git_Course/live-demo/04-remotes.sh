#!/usr/bin/env bash
source "$(dirname "$0")/lib.sh"

title "Demo 04: Remote repository (do developers, ek server)"
newdir remote-demo

section "Part A: Setup. Server aur do developers"
say "Hum GitHub ki jagah ek 'bare repository' banayenge. Ye bina working folder ka repo hota hai," \
    "bilkul waisa jaisa GitHub ke server par hota hai."
run "git init --bare -b main server.git"
run "git clone server.git devA"
say "'devA' = Developer A ka laptop. Warning 'cloned an empty repository' normal hai."
run "cd devA"
run 'echo "# Team Repo" > README.md && git add . && git commit -m "Add README"'
run "git remote -v"
say "'origin' sirf ek nickname hai server ke URL ka."
run "git push -u origin main"
say "'-u' = local main ko origin/main se jodta hai (upstream). Aage se sirf 'git push' / 'git pull' kaafi hoga."
run "git branch -vv"
run "cd .."
run "git clone server.git devB"
say "Developer B ne project clone kiya, usko A ka README mil gaya."
run "ls devB"
pause

section "Part B: fetch vs pull"
run "cd devA"
run 'echo "A: more info" >> README.md && git commit -am "A updates README" && git push'
run "cd ../devB"
run "git log --oneline"
say "B ke paas abhi A ka naya commit nahi hai. B ko pata bhi nahi."
run "git fetch origin"
run "git log --oneline --all"
say "Fetch ke baad 'origin/main' aage hai par B ki apni 'main' wahin hai." \
    "Fetch sirf download karta hai, aapka kaam nahi badalta. Safe hai."
run "git log main..origin/main --oneline"
say "Ye dikhata hai ki origin me aise kaun se commits hain jo mere paas nahi."
run "git pull"
run "git log --oneline"
say "pull = fetch + merge. Ab B ki main bhi update ho gayi."
pause

section "Part C: Push reject hona"
run 'echo "B notes" > b.txt && git add . && git commit -m "B adds b.txt" && git push'
run "cd ../devA"
run 'echo "A notes" > a.txt && git add . && git commit -m "A adds a.txt"'
run "git push"
warn "REJECTED! Server par B ka commit hai jo A ke paas nahi. Git kisi ka kaam overwrite nahi karne deta."
run "git pull --rebase"
say "A ka commit B ke commit ke UPAR rakh diya gaya. History seedhi rehti hai."
run "git push"
graph
pause

section "Part D: Remote branch aur cleanup"
run "git switch -c feature/demo"
run 'echo f > f.txt && git add . && git commit -m "Add f"'
run "git push -u origin feature/demo"
run "git branch -r"
say "origin/feature/demo ab server par hai."
run "git push origin --delete feature/demo"
run "git branch -r"
say "Server se gayi. Dusre developer ke laptop par 'git fetch --prune' se uski purani copy bhi saaf hoti hai."

finish
