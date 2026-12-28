#!/usr/bin/env bash
source "$(dirname "$0")/lib.sh"

title "Demo 06: Rebase, Cherry-pick, Stash, Tags"
newdir rebase
git init -q -b main
hidden 'echo "base" > app.txt && git add . && git commit -m "M1 base"'
hidden "git switch -c feature/x"
hidden 'echo f1 > f1.txt && git add . && git commit -m "F1"'
hidden 'echo f2 > f2.txt && git add . && git commit -m "F2"'
hidden "git switch main"
hidden 'echo m2 > m2.txt && git add . && git commit -m "M2"'

section "Part A: Rebase"
say "Situation: main me M2 aaya, feature/x me F1 aur F2 hain. Dono ke raaste alag ho gaye."
graph
run "git switch feature/x"
run "git rebase main"
graph
say "Seedhi line ban gayi: M1 -> M2 -> F1 -> F2. Rebase ne F1, F2 ko uthaya aur M2 ke UPAR dobara rakh diya." \
    "Ye NAYE commits hain (hash badal gaya), merge commit nahi bana."
warn "Rule: Sirf apne local/personal branch ko rebase karo. Jo commit dusre pull kar chuke hain, unhe rebase mat karo."
pause

section "Part B: Interactive rebase (commits squash karna)"
say "PR se pehle messy 'wip' commits ko ek saaf commit me badalte hain."
run 'echo a > a.txt && git add . && git commit -m "wip 1"'
run 'echo b > b.txt && git add . && git commit -m "wip 2"'
run 'echo c > c.txt && git add . && git commit -m "fix typo"'
run "git log --oneline -4"
say "Normally 'git rebase -i HEAD~3' editor kholta hai jahan 2nd aur 3rd 'pick' ko 'squash' likhte hain." \
    "Demo me wo editing automatic kar rahe hain."
run "GIT_SEQUENCE_EDITOR=\"sed -i '2,3s/^pick/squash/'\" git rebase -i HEAD~3"
run 'git commit --amend -m "Add a, b and c files"'
run "git log --oneline -4"
say "3 commits ka 1 ban gaya."
pause

section "Part C: Cherry-pick (sirf ek commit copy karna)"
run "git branch release/1.0 main"
run 'echo "bugfix" > fix.txt && git add . && git commit -m "Fix critical bug"'
run "git log --oneline -1"
run "git switch release/1.0"
run "ls"
say "release branch me abhi fix.txt nahi hai. Hum sirf wahi ek commit yahan chahte hain, poori feature nahi."
run "git cherry-pick feature/x"
run "git log --oneline -3"
run "ls"
say "Sirf 'Fix critical bug' aaya. Hotfix ko release branch me pahunchane ka standard tarika hai."
pause

section "Part D: Stash (adhura kaam parking me rakhna)"
run "git switch feature/x"
run 'echo "half done work" >> f1.txt'
run "git status --short"
say "Ab manager bolta hai 'turant release/1.0 par bug dekho'. Branch badalne ki koshish karte hain:"
run "git switch release/1.0"
say "Git ne mana kar diya (ya change saath le aaya). Kachcha kaam commit bhi nahi karna chahte. Stash use karo."
run 'git stash push -m "wip f1 edit"'
run "git status --short"
run "git stash list"
run "git switch release/1.0"
say "(yahan urgent kaam karo)"
run "git switch feature/x"
run "git stash pop"
run "cat f1.txt"
say "Adhura kaam wapas aa gaya aur stash list se hat gaya."
pause

section "Part E: Tags (release ka nishaan)"
run 'git tag -a v1.0.0 -m "Release 1.0.0"'
run "git tag"
run "git show v1.0.0 --stat"
run "git log --oneline --decorate -3"
say "Branch har commit ke saath aage badhti hai. Tag hamesha usi ek commit par rehta hai." \
    "Isliye release (v1.0.0, v1.0.1 ...) tag se mark karte hain. Remote par bhejne ke liye: git push origin v1.0.0"

finish
