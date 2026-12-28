# Common Errors & Troubleshooting

> Yeh file un Git errors ko cover karti hai jo har beginner (aur kabhi-kabhi experienced dev) ke saath hote hain. Har error ke liye: **1) Error explanation, 2) Possible causes, 3) How to reproduce safely, 4) Step-by-step solution, 5) Prevention tips.** Actual error message text bhi diya hai. Language simple Hinglish.

> **Note:** SHA / commit IDs *illustrative* hain (`a1b2c3d` type). Credentials hamesha placeholder hain (`ghp_xxxx`). Koi real secret ya fake output nahi.

---

## Table of Contents

1. [fatal: not a git repository](#1-fatal-not-a-git-repository)
2. [nothing to commit, working tree clean](#2-nothing-to-commit-working-tree-clean)
3. [Merge conflict](#3-merge-conflict)
4. [Non-fast-forward push rejection](#4-non-fast-forward-push-rejection)
5. [Detached HEAD](#5-detached-head)
6. [Authentication failed (HTTPS/PAT)](#6-authentication-failed-httpspat)
7. [Permission denied (publickey) — SSH](#7-permission-denied-publickey--ssh)
8. [error: untracked files would be overwritten](#8-error-untracked-files-would-be-overwritten)
9. [Your local changes would be overwritten](#9-your-local-changes-would-be-overwritten)
10. [Accidentally deleted branch (recover via reflog)](#10-accidentally-deleted-branch-recover-via-reflog)
11. [Wrong commit message (amend / rebase)](#11-wrong-commit-message-amend--rebase)
12. [Accidentally committed a secret](#12-accidentally-committed-a-secret)

---

## 1. fatal: not a git repository

**Actual message:**
```
fatal: not a git repository (or any of the parent directories): .git
```

### 1) Error explanation
Aap koi `git` command (jaise `git status`) aise folder mein chala rahe ho jo **Git repository hai hi nahi** — yani wahan koi `.git` folder nahi hai. Git ko pata hi nahi kahan history rakhni/dhoondhni hai.

### 2) Possible causes
- Galat folder mein ho (repo kahin aur hai).
- Abhi tak `git init` ya `git clone` kiya hi nahi.
- Galti se `.git` folder delete ho gaya.

### 3) How to reproduce safely
```bash
mkdir /tmp/not-a-repo && cd /tmp/not-a-repo
git status
```
Yeh upar wala error dega — bilkul safe hai, koi nuksan nahi.

### 4) Step-by-step solution
```bash
# Step 1: Pehle check karo — kya yeh repo hai?
git rev-parse --is-inside-work-tree
# agar "fatal" aaye to repo nahi hai

# Step 2a: Agar naya project hai →
git init

# Step 2b: Agar existing project chahiye →
git clone https://github.com/acme/student-portfolio.git
cd student-portfolio

# Step 2c: Agar aap galat folder mein the →
cd /sahi/path/to/your-repo
git status
```

### 5) Prevention tips
- Command chalane se pehle `pwd` aur `ls -a` se confirm karo (`.git` dikhe).
- Terminal prompt mein current branch dikhane wala setup use karo (saaf pata chalta repo mein ho).

---

## 2. nothing to commit, working tree clean

**Actual message:**
```
On branch main
nothing to commit, working tree clean
```

### 1) Error explanation
Yeh asal mein **error nahi** — ek info message hai. Iska matlab: aapki working directory aur last commit ekdum same hain. Commit karne ke liye kuch naya hai hi nahi.

### 2) Possible causes
- Aap pehle hi sab commit kar chuke.
- Jo changes socha woh actually save hi nahi hue (editor mein save bhoole).
- Changes ek aise file mein hain jo `.gitignore` mein hai (Git use ignore kar raha).
- Galat folder / galat branch par ho.

### 3) How to reproduce safely
```bash
cd your-repo
git commit -m "test"        # bina kisi change ke
```
Output upar wala message. Safe.

### 4) Step-by-step solution
```bash
# Step 1: Kya sach mein koi change hai?
git status

# Step 2: Editor mein file save hui? Dubara save karo (Ctrl+S).

# Step 3: Kya file ignore to nahi?
git check-ignore -v path/to/file
# output aaye to woh file .gitignore ki wajah se ignore ho rahi

# Step 4: Sahi branch par ho?
git branch --show-current
```
Agar genuinely kuch commit nahi karna, to sab theek — aage badho.

### 5) Prevention tips
- Commit se pehle hamesha `git status` / `git diff`.
- Editor mein auto-save on rakho.
- `.gitignore` ko samajh kar likho (zaroori files ignore na ho jaayein).

---

## 3. Merge conflict

**Actual message:**
```
Auto-merging style.css
CONFLICT (content): Merge conflict in style.css
Automatic merge failed; fix conflicts and then commit the result.
```
File ke andar:
```
<<<<<<< HEAD
body { background: white; }
=======
body { background: black; }
>>>>>>> feature-dark-mode
```

### 1) Error explanation
Do branches ne **same file ki same lines** alag-alag tareeke se badli. Git khud decide nahi kar sakta kaunsa rakhna hai, isliye aapse manually choose karne ko kehta hai.

### 2) Possible causes
- Do logon ne same line edit ki aur dono merge/pull hue.
- Rebase ke dauraan same jagah overlap.
- Long-lived branch jo bahut peeche reh gayi thi.

### 3) How to reproduce safely
```bash
cd /tmp && rm -rf conflict-demo && mkdir conflict-demo && cd conflict-demo
git init -q
echo "line one" > file.txt
git add . && git commit -qm "base"

git switch -c branch-a
echo "A version" > file.txt
git commit -qam "A"

git switch main
echo "B version" > file.txt
git commit -qam "B"

git merge branch-a      # yahan conflict aayega
```

### 4) Step-by-step solution
```bash
# Step 1: Kaunsi files conflicted?
git status
# "both modified: file.txt" dikhega

# Step 2: File khol kar <<<<<<< ======= >>>>>>> markers dhoondho.
#   HEAD aur =======  ke beech = aapki branch ka content
#   ======= aur >>>>>>> ke beech = aane wali branch ka content

# Step 3: Markers hata kar FINAL sahi content likho (jo chahiye).

# Step 4: Resolved file ko stage karo
git add file.txt

# Step 5: Merge complete karo
git commit                 # (merge message auto bhar aata hai)

# Agar beech mein ghabra jaao / galti ho:
git merge --abort          # safe, merge se pehle wali state
```
Modern help: `git mergetool` ya VS Code ka built-in conflict resolver use karo.

### 5) Prevention tips
- Chhoti, short-lived branches rakho; regularly `main` se sync (`git pull --rebase`).
- Team mein kaam baanto taaki log same file ki same jagah na chhede.
- Merge se pehle `git fetch` + review.

---

## 4. Non-fast-forward push rejection

**Actual message:**
```
To github.com:acme/student-portfolio.git
 ! [rejected]        main -> main (non-fast-forward)
error: failed to push some refs to 'github.com:acme/student-portfolio.git'
hint: Updates were rejected because the remote contains work that you do
hint: not have locally. This is usually caused by another repository pushing
hint: to the same ref. You may want to first integrate the remote changes
hint: (e.g., 'git pull ...') before pushing again.
```

### 1) Error explanation
Remote (GitHub) par aise commits hain jo aapke local mein nahi hain. Agar Git aapka push accept kar le to woh remote ke naye commits **mita** deta — isse bachane ke liye reject kar deta hai.

### 2) Possible causes
- Kisi teammate ne aapse pehle push kar diya.
- Aapne GitHub web UI se seedha edit kiya.
- Alag computer se pehle push kiya tha.

### 3) How to reproduce safely
Do clones banao, ek se commit+push karo, doosre se (bina pull kiye) commit+push karo — doosra reject hoga. (Test repo par hi karo.)

### 4) Step-by-step solution
```bash
# Step 1: Remote ke changes laao aur apne upar rakho (clean history)
git pull --rebase origin main

# Step 2a: Agar conflict aaye, resolve karo phir:
git add <resolved-files>
git rebase --continue

# Step 3: Ab push karo
git push origin main
```
> **Kabhi bhi** iss error ko `git push --force` se mat daboo — woh teammate ka kaam mita dega. Agar sach mein force zaroori hai (apni private branch), to `git push --force-with-lease` use karo (safer).

### 5) Prevention tips
- Push se pehle hamesha `git pull --rebase`.
- `git config --global pull.rebase true` set karo (clean linear history).
- Feature-branch + Pull Request workflow use karo.

---

## 5. Detached HEAD

**Actual message:**
```
Note: switching to 'a1b2c3d'.

You are in 'detached HEAD' state. You can look around, make experimental
changes and commit them, and you can discard any commits you make in this
state without impacting any branches by switching back to a branch.
```

### 1) Error explanation
Normally HEAD kisi **branch** ko point karta hai. Jab aap seedhe ek commit SHA / tag checkout karte ho, to HEAD kisi branch ko nahi, ek **specific commit** ko point karne lagta hai — yani "detached". Yahan naye commits kisi branch se jude nahi hote, isliye baad mein "lost" ho sakte hain.

### 2) Possible causes
- `git checkout <sha>` ya `git checkout <tag>` chalaya.
- `git switch --detach` kiya.
- CI/scripts jo specific commit par checkout karte hain.

### 3) How to reproduce safely
```bash
cd your-repo
git checkout HEAD~1       # ek commit peeche → detached HEAD
git switch -                # wapas aane ke liye (neeche solution)
```

### 4) Step-by-step solution
```bash
# Case A: Aapne detached state mein kuch NAHI banaya →
git switch main            # bas wapas apni branch par

# Case B: Aapne detached state mein commits banaye aur BACHANE hain →
git switch -c rescue-branch   # abhi, yahin par branch bana lo
# ab woh commits "rescue-branch" par safe hain

# Case C: Branch bina banaye nikal gaye aur commit kho gaya →
git reflog                 # SHA dhoondho
git switch -c rescue-branch <woh-sha>
```

### 5) Prevention tips
- Experiment karna ho to pehle hi `git switch -c temp` se branch bana lo.
- Branch switch ke liye `git switch` use karo (`checkout <sha>` nahi).
- Detached state mein ho to turant branch bana lo agar commit karna hai.

---

## 6. Authentication failed (HTTPS/PAT)

**Actual message:**
```
remote: Support for password authentication was removed on August 13, 2021.
remote: Please see https://docs.github.com/...
fatal: Authentication failed for 'https://github.com/acme/student-portfolio.git/'
```

### 1) Error explanation
GitHub ne HTTPS par **account password** se push/pull band kar diya hai. Ab aapko ek **Personal Access Token (PAT)** chahiye — ek special token jo password ki jagah use hota hai (format `ghp_xxxx...`).

### 2) Possible causes
- Aap apna GitHub login password daal rahe ho (ab allowed nahi).
- PAT expire ho gaya ya galat scope.
- Credential manager mein purana/galat token cached hai.

### 3) How to reproduce safely
Kisi private repo par HTTPS se push karo bina valid token ke — yeh error aayega. (Koi data nuksan nahi.)

### 4) Step-by-step solution
```bash
# Step 1: GitHub par PAT banao
#   GitHub → Settings → Developer settings → Personal access tokens
#   → Fine-grained ya classic → repo scope do → generate
#   Token sirf ek baar dikhta hai, copy kar lo. Looks like: ghp_xxxxxxxxxxxx

# Step 2: Jab Git username/password maange:
#   Username: your-github-username
#   Password: ghp_xxxxxxxxxxxx     <-- yahan PAT paste karo (asli password NAHI)

# Step 3: Token yaad rakhne ke liye credential helper:
git config --global credential.helper store      # file mein (simple)
# ya behtar (OS keychain):
#   macOS:   git config --global credential.helper osxkeychain
#   Windows: git config --global credential.helper manager

# Step 4: Purana cached galat token hatao (agar hai):
git credential-cache exit
# ya SSH par switch kar lo (niche section 7)
```

### 5) Prevention tips
- PAT ko kabhi code/commit mein mat likho. Password manager mein rakho.
- Fine-grained token with least scope + expiry use karo.
- Frequent kaam ke liye HTTPS+PAT ke bajaye **SSH** set karna aasaan rehta.

---

## 7. Permission denied (publickey) — SSH

**Actual message:**
```
git@github.com: Permission denied (publickey).
fatal: Could not read from remote repository.

Please make sure you have the correct access rights
and the repository exists.
```

### 1) Error explanation
Aap SSH se GitHub se connect kar rahe ho, par GitHub aapki **SSH key** ko pehchaan nahi paaya. Ya to key bani nahi, ya GitHub account par add nahi, ya agent mein load nahi.

### 2) Possible causes
- SSH key banayi hi nahi.
- Public key GitHub account mein add nahi ki.
- ssh-agent mein key load nahi.
- Galat remote URL (HTTPS vs SSH mix).

### 3) How to reproduce safely
```bash
ssh -T git@github.com
```
Agar key setup nahi, to yeh "Permission denied (publickey)" dega. Bilkul safe test hai.

### 4) Step-by-step solution
```bash
# Step 1: Key hai? Check:
ls -al ~/.ssh
# id_ed25519.pub dikhe to key hai

# Step 2: Nahi hai to banao (modern, recommended):
ssh-keygen -t ed25519 -C "your_email@example.com"
# Enter dabate jao (default path, passphrase optional)

# Step 3: Agent start + key add
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519

# Step 4: Public key copy karke GitHub par add karo
cat ~/.ssh/id_ed25519.pub
#   GitHub → Settings → SSH and GPG keys → New SSH key → paste

# Step 5: Test
ssh -T git@github.com
# Expected: "Hi username! You've successfully authenticated..."

# Step 6: Remote URL SSH par set karo (agar HTTPS tha)
git remote set-url origin git@github.com:acme/student-portfolio.git
```

### 5) Prevention tips
- `ed25519` key use karo (modern, secure).
- Private key (`id_ed25519`, bina `.pub`) kabhi share/commit mat karo.
- Naye computer par key dubara add karni padti — har machine ki apni key.

---

## 8. error: untracked files would be overwritten

**Actual message:**
```
error: The following untracked working tree files would be overwritten by merge:
	notes.txt
Please move or remove them before you merge.
Aborting
```

### 1) Error explanation
Jo operation (merge/pull/checkout) aap kar rahe ho, woh ek **untracked** file (jo Git track nahi karta) ko overwrite kar dega. Git aapki local file ko bina pooche mitana nahi chahta, isliye ruk jaata hai.

### 2) Possible causes
- Aapke paas ek file (`notes.txt`) local hai jo track nahi, aur incoming branch mein usi naam ki file aa rahi.
- Pehle ek file `.gitignore` mein thi, ab repo mein add ho gayi.

### 3) How to reproduce safely
```bash
cd /tmp && rm -rf untracked-demo && mkdir untracked-demo && cd untracked-demo
git init -q
git commit -qm "empty" --allow-empty
git switch -c feature
echo "from branch" > notes.txt
git add . && git commit -qm "add notes"
git switch main
echo "local untracked" > notes.txt      # untracked local file, same naam
git merge feature                         # error aayega
```

### 4) Step-by-step solution
```bash
# Option A: Local file bachani hai → naam badlo / move karo
mv notes.txt notes.local.txt
git merge feature          # ab chalega

# Option B: Local file ki zaroorat nahi → hata do
rm notes.txt
git merge feature

# Option C: Local file ko hi commit karna tha →
git add notes.txt && git commit -m "keep my notes"
# phir merge/pull (conflict aaye to resolve karo)
```

### 5) Prevention tips
- Important local files ko ya to commit karo ya `.gitignore` mein daalo.
- Merge/pull se pehle `git status` se untracked files dekh lo.
- Working directory saaf rakho.

---

## 9. Your local changes would be overwritten

**Actual message:**
```
error: Your local changes to the following files would be overwritten by checkout:
	style.css
Please commit your changes or stash them before you switch branches.
Aborting
```
(Pull par: `... overwritten by merge. Please commit your changes or stash them before you merge.`)

### 1) Error explanation
Aapke paas **uncommitted changes** hain ek file mein, aur aap branch switch / pull kar rahe ho jo usi file ko badlega. Git aapka saved-na-kiya kaam mitana nahi chahta, isliye rok deta hai.

### 2) Possible causes
- Kaam ke beech (uncommitted) branch switch / pull try kiya.
- Bhool gaye ki file modify ki hui hai.

### 3) How to reproduce safely
```bash
cd your-repo
echo "/* wip */" >> style.css     # uncommitted change
git switch some-other-branch       # error (agar us branch mein style.css alag hai)
```

### 4) Step-by-step solution
```bash
# Option A: Changes ko temporary side mein rakho (best)
git stash push -m "wip style"
git switch other-branch          # ab chalega
# wapas aakar:
git switch -
git stash pop                    # changes wapas

# Option B: Changes ready hain → commit karo
git add style.css
git commit -m "WIP: style tweaks"
git switch other-branch

# Option C: Changes bekaar the → discard (DHYAAN: gayab ho jaayenge)
git restore style.css
git switch other-branch
```

### 5) Prevention tips
- Branch switch / pull se pehle kaam commit ya stash karo.
- Chhote-chhote commits ki aadat daalo.
- `git status` regularly dekho.

---

## 10. Accidentally deleted branch (recover via reflog)

**Actual message (delete ke waqt):**
```
Deleted branch feature-payment (was a1b2c3d).
```
(Aur baad mein `git switch feature-payment` par: `fatal: invalid reference: feature-payment`)

### 1) Error explanation
Aapne ek branch (`-d` ya `-D`) delete kar di jisme zaroori kaam tha. Branch naam gaya, par uske **commits abhi bhi Git ke andar hote hain** (turant garbage-collect nahi hote). `git reflog` HEAD ki har movement ka record rakhta hai — usse SHA dhoondh kar branch wapas bana sakte ho.

### 2) Possible causes
- Galti se `git branch -D feature-payment` chala diya.
- Sochha kaam merge ho gaya tha, par nahi hua tha.

### 3) How to reproduce safely
```bash
cd /tmp && rm -rf reflog-demo && mkdir reflog-demo && cd reflog-demo
git init -q
git commit -qm "base" --allow-empty
git switch -c feature-payment
git commit -qm "important work" --allow-empty
git switch main
git branch -D feature-payment     # "deleted ... (was <sha>)"
```

### 4) Step-by-step solution
```bash
# Step 1: Reflog mein delete hui branch ka last commit dhoondho
git reflog
# kuch aisa:
#   a1b2c3d HEAD@{2}: commit: important work
#   e4f5g6h HEAD@{3}: checkout: moving from main to feature-payment

# (Delete output ka "(was a1b2c3d)" SHA bhi seedha kaam aata.)

# Step 2: Us SHA par branch dubara bana do
git branch feature-payment a1b2c3d

# Step 3: Verify
git switch feature-payment
git log --oneline
# "important work" wapas dikhega
```

### 5) Prevention tips
- Delete se pehle default `-d` (safe) use karo, `-D` sirf pakka ho tab.
- Delete output ka `(was <sha>)` note kar lo.
- Zaroori kaam ko push kar do (remote par rahega to local delete se farak nahi padta).
- Reflog default ~90 din tak reachable rakhta — par jitni jaldi recover karo utna behtar.

---

## 11. Wrong commit message (amend / rebase)

**Situation:** Commit ho gaya par message mein typo / galti hai.
```
[main a1b2c3d] Add contct form     <- "contct" typo
```

### 1) Error explanation
Yeh error nahi — ek galti hai jise fix karna hai. Latest commit ka message `--amend` se badal sakte ho. Puraane (deeper) commit ka message interactive rebase se.

### 2) Possible causes
- Jaldi mein typo.
- Galat message (galat ticket number, galat description).

### 3) How to reproduce safely
```bash
cd /tmp && rm -rf amend-demo && mkdir amend-demo && cd amend-demo
git init -q
echo x > a.txt && git add . && git commit -qm "Add contct form"
git log --oneline
```

### 4) Step-by-step solution
```bash
# Case A: LATEST commit ka message (abhi push NAHI kiya) →
git commit --amend -m "Add contact form"
git log --oneline
# naya SHA aayega, message theek

# Case B: PURANA commit (e.g. 3 commits peeche) →
git rebase -i HEAD~3
#   editor khulega; jis commit ko theek karna hai uske aage
#   "pick" ko "reword" karo, save+close.
#   Phir Git us commit ka message editor mein dega — theek karke save.

# Case C: Commit ALREADY PUSHED tha →
#   amend/rebase SHA badal dega → push reject hoga.
#   Apni private branch par:
git push --force-with-lease
#   Shared branch par message rewrite se bacho (team confuse hoti).
```

### 5) Prevention tips
- Commit se pehle message dubara padho.
- Achhe message convention follow karo (imperative: "Add", "Fix").
- Pushed/shared history rewrite se bacho — `--force-with-lease` hi, plain `--force` nahi.

---

## 12. Accidentally committed a secret

**Situation:** Galti se API key / password / `.env` commit (ya push) ho gaya.
```
[main a1b2c3d] Add config
 1 file changed, 2 insertions(+)
  (config.js mein: const API_KEY = "ghp_xxxxxxxxxxxxxxxx")
```

### 1) Error explanation
Secret (jaise token `ghp_xxxx`, DB password) Git history mein chala gaya. **Sabse pehli aur sabse zaroori baat:** secret ab "leaked" maana jaayega — sirf history se hatana kaafi nahi, usey **rotate (badalna)** zaroori hai, kyunki jo push ho gaya woh copy ho sakta hai.

### 2) Possible causes
- `.env` / config file `.gitignore` mein nahi thi aur `git add -A` ho gaya.
- Hardcoded key code mein.

### 3) How to reproduce safely
```bash
cd /tmp && rm -rf secret-demo && mkdir secret-demo && cd secret-demo
git init -q
echo 'API_KEY=ghp_xxxxxxxxxxxx' > .env       # dummy/fake placeholder only
git add . && git commit -qm "add env"
```
(Yahan sirf fake placeholder use karo — kabhi real secret se demo mat karo.)

### 4) Step-by-step solution
```bash
# ===== STEP 0 (SABSE ZAROORI): Secret ROTATE karo =====
# Jo token/key leak hua usey provider par turant REVOKE + naya generate karo.
# (GitHub PAT → Settings → revoke; cloud key → console se rotate.)
# History cleanup baad mein — pehle secret ko bekaar kar do.

# Step 1: Aage ke liye ignore karo + working tree se hatao (track band)
echo ".env" >> .gitignore
git rm --cached .env
git commit -m "Stop tracking .env; add to gitignore"

# Step 2: History se poori tarah mitao.
# Recommended modern tool: git-filter-repo (install karna padta)
git filter-repo --invert-paths --path .env

# (Alternative: BFG Repo-Cleaner — bhi popular aur fast.)
# Purane `git filter-branch` se bacho; deprecated + slow.

# Step 3: Remote par force-update (team ko warn karke)
git push origin --force --all
git push origin --force --tags

# Step 4: Team ko bolo re-clone / reset karein (history badli hai).
```

### 5) Prevention tips
- `.env`, `*.pem`, `credentials.json` ko **shuruaat se** `.gitignore` mein rakho.
- Commit se pehle `git diff --staged` padho — secret to nahi ja raha?
- `git-secrets` / pre-commit hooks lagao jo secrets detect karein.
- Secrets ko environment variables / secret manager mein rakho, code mein kabhi nahi.
- Yaad rakho: **leaked = rotate.** History clean karna alag cheez hai; rotate pehle.

---

> **General troubleshooting mantra:**
> 1. `git status` — abhi kahan ho?
> 2. `git log --oneline --graph --all` — history kaisi dikhti?
> 3. `git reflog` — "maine kya-kya kiya?" (recovery ka doston).
> 4. Risky fix se pehle backup: `git branch backup-$(date +%s)`.
> Ghabrao mat — Git mein zyadatar cheezein recover ho jaati hain (khaaskar jo commit ho chuka).
