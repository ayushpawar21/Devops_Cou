#!/usr/bin/env bash
source "$(dirname "$0")/lib.sh"

title "Demo 02: Core workflow (add, commit, diff, .gitignore, log)"
newdir shop
git init -q -b main

section "Part A: Alag kaam, alag commit"
say "Ek commit = ek logical change. Isse history padhna aur kuch undo karna aasan hota hai."
run 'echo "# Shop App" > README.md'
run "git add README.md"
run 'git commit -m "Add README"'
run 'echo "def add_to_cart(): pass" > cart.py'
run 'echo "def pay(): pass" > pay.py'
run "git status --short"
say "Dono files nayi hain par hum unhe ALAG commits me daalenge, kyunki kaam alag hai."
run "git add cart.py"
run 'git commit -m "Add cart module"'
run "git add pay.py"
run 'git commit -m "Add payment module"'
run "git log --oneline"
warn "Aadat banao: 'git add .' se pehle 'git status' dekho. Galti se kuch extra commit na ho."
pause

section "Part B: Partial staging (git add -p)"
say "Kabhi ek file me 2 alag changes hote hain. 'git add -p' se hum sirf ek change commit kar sakte hain."
hidden 'printf "line1\nline2\nline3\nline4\nline5\nline6\nline7\nline8\nline9\nline10\n" > notes.txt'
hidden "git add notes.txt && git commit -m 'Add notes'"
hidden "sed -i 's/^line1\$/LINE1-changed/; s/^line10\$/LINE10-changed/' notes.txt"
run "git diff"
say "Do jagah change hua hai: line1 aur line10. Ab pehla chunk 'y' (stage), dusra 'n' (skip) bolenge."
run "printf 'y\nn\n' | git add -p notes.txt"
run "git diff --staged"
say "Sirf LINE1 staged hai."
run "git diff"
say "LINE10 abhi bhi unstaged hai. Ab pehla commit karte hain."
run 'git commit -m "Change line 1"'
run "git commit -am 'Change line 10'"
run "git log --oneline"
pause

section "Part C: .gitignore"
say "Kuch files kabhi commit nahi karni: secrets (.env), logs, build output, node_modules."
run 'echo "SECRET_KEY=abc123" > .env'
run 'echo "debug info" > app.log'
run "git status --short"
say "Dono file 'untracked' dikh rahi hain. Galti se 'git add .' kiya to secret commit ho jayega!"
run 'printf ".env\n*.log\n" > .gitignore'
run "git status --short"
say ".env aur app.log gayab. Ab sirf .gitignore file nayi dikh rahi hai."
run "git add .gitignore"
run 'git commit -m "Add .gitignore"'
pause

section "Part D: Common galti, tracked file ko ignore karna"
run 'echo "temp" > temp.log'
run "git add -f temp.log"
run 'git commit -m "Oops, committed a log file"'
say "Ab temp.log tracked hai. Ab '.gitignore' uspar kaam NAHI karega kyunki wo pehle se tracked hai."
run "git rm --cached temp.log"
run 'git commit -m "Stop tracking temp.log"'
run "git status --short"
say "'--cached' ka matlab: Git se hata do, par disk par file rehne do."
pause

section "Part E: History padhna"
run "git log --oneline --graph --decorate"
run "git log --stat -3"
say "--stat se pata chalta hai kis commit me kaun si file kitni badli."
run "git log --oneline -- cart.py"
say "Sirf un commits ko dikhata hai jinhone cart.py ko chhua."
run "git show HEAD~1 --stat"

finish
