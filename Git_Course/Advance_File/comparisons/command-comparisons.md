# Command Comparisons

> Yeh file un Git commands ko compare karti hai jo **dikhne mein similar** lagte hain par kaam alag karte hain. Har pair ke liye hum 7 cheezein cover karte hain: **Purpose, Key Differences (table), Example, When to Use, When to Avoid, Risks, Best Practices.** Language simple Hinglish hai.

> **Note:** Saare SHA / commit IDs *illustrative* hain (jaise `a1b2c3d`) — aapke system par alag honge. Koi bhi output fake nahi hai, par real repo mein thoda alag dikh sakta hai.

---

## Table of Contents

1. [git add . vs git add -A](#1-git-add--vs-git-add--a)
2. [git fetch vs git pull](#2-git-fetch-vs-git-pull)
3. [git merge vs git rebase](#3-git-merge-vs-git-rebase)
4. [git reset vs git revert](#4-git-reset-vs-git-revert)
5. [git restore vs git reset](#5-git-restore-vs-git-reset)
6. [git switch vs git checkout](#6-git-switch-vs-git-checkout)
7. [git stash apply vs git stash pop](#7-git-stash-apply-vs-git-stash-pop)
8. [git branch -d vs git branch -D](#8-git-branch--d-vs-git-branch--d)
9. [git commit vs git push](#9-git-commit-vs-git-push)
10. [git clone vs git init](#10-git-clone-vs-git-init)

---

## 1. git add . vs git add -A

### 1) Purpose
Dono commands changes ko **staging area** mein daalte hain taaki agle `commit` mein shaamil ho. Farak sirf is baat ka hai ki **kaunsi jagah ke** changes stage hote hain aur **deletions** handle hoti hain ya nahi.

### 2) Key Differences

| Point | `git add .` | `git add -A` |
|-------|-------------|--------------|
| Scope | Sirf **current directory** aur uske andar ke changes | Poore **repository** ke changes (chahe aap kisi bhi folder mein ho) |
| New (untracked) files | Stage hote hain | Stage hote hain |
| Modified files | Stage hote hain | Stage hote hain |
| Deleted files | Stage hote hain (modern Git 2.x mein) | Stage hote hain |
| Mental model | "Yahaan se niche sab" | "Pura project sab" |

> **Modern Git note:** Git 2.0+ mein `git add .` bhi deletions ko stage karta hai (purane Git 1.x mein nahi karta tha). Difference ab mainly **directory scope** ka hai: `.` = current folder se niche, `-A` = whole repo.

### 3) Example
```bash
# Project structure:
#   repo/
#     src/app.js      (modified)
#     README.md       (modified)
#     old.txt         (deleted)

cd repo/src

git add .
git status -s
```
Output:
```
M  app.js
 M ../README.md
 D ../old.txt
```
Yahaan `app.js` **staged** (left column `M`) hai, par `README.md` aur `old.txt` abhi bhi unstaged (`src` folder ke bahar hain). Ab compare karo:
```bash
git reset            # staging clear kiya demo ke liye
git add -A
git status -s
```
Output:
```
M  app.js
M  README.md
D  old.txt
```
Ab sab kuch staged hai (left column mein letters).

### 4) When to Use
- `git add .` — jab aap jaan-boojh kar **sirf ek sub-folder** ke changes commit karna chahte ho.
- `git add -A` — jab aap **saare changes** ek saath commit karna chahte ho (sabse common daily use).

### 5) When to Avoid
- Tab avoid karo jab aapke paas aise files/changes hain jo aap **commit nahi karna** chahte (jaise debug files, secrets). Dono commands "sab daal do" type hain — selective nahi.
- Secrets ya temp files repo mein ho to pehle `.gitignore` theek karo.

### 6) Risks
- Galti se unwanted file (jaise `.env`, `node_modules`) stage ho sakti hai agar `.gitignore` sahi na ho.
- `git add .` ke saath beginners sochte hain "sab stage ho gaya" — par doosre folders ke changes reh jaate hain. Confusion.

### 7) Best Practices
- Stage karne se pehle hamesha `git status` chalao.
- Selective staging ke liye `git add -p` (patch mode) seekho — chunk-by-chunk control milta hai.
- `.gitignore` properly set karo taaki add-all safe rahe.

---

## 2. git fetch vs git pull

### 1) Purpose
Dono remote (jaise GitHub) se naye commits laate hain. `fetch` sirf **download** karta hai, aapki working files ko touch nahi karta. `pull` = `fetch` + `merge` (ya `rebase`) — download karke turant aapki branch mein **integrate** bhi kar deta hai.

### 2) Key Differences

| Point | `git fetch` | `git pull` |
|-------|-------------|------------|
| Kya karta hai | Remote data download | Download + merge/rebase into current branch |
| Working directory badalti hai? | Nahi | Haan |
| Safe hai? | Bahut safe (read-only jaisa) | Conflict la sakta hai |
| Formula | `fetch` | `fetch` + `merge` (default) |
| Review possible? | Haan, merge se pehle dekh sakte ho | Nahi, seedha apply |

### 3) Example
```bash
git fetch origin
```
Output:
```
remote: Enumerating objects: 8, done.
remote: Counting objects: 100% (8/8), done.
From github.com:acme/student-portfolio
   a1b2c3d..e4f5g6h  main       -> origin/main
```
Abhi aapki local `main` wahi hai. Difference dekho:
```bash
git log --oneline main..origin/main
```
Output:
```
e4f5g6h (origin/main) Add contact section
```
Ab jab ready ho:
```bash
git merge origin/main
```
Ya seedha pull:
```bash
git pull origin main
```
Output:
```
Updating a1b2c3d..e4f5g6h
Fast-forward
 contact.html | 12 ++++++++++++
 1 file changed, 12 insertions(+)
```

### 4) When to Use
- `git fetch` — jab aap pehle **dekhna** chahte ho ki remote par kya aaya, phir decide karoge.
- `git pull` — jab aap confident ho aur turant up-to-date hona chahte ho (daily sync).

### 5) When to Avoid
- `git pull` tab avoid karo jab aapke paas **uncommitted local changes** hain jo conflict kar sakte hain — pehle commit/stash karo.
- `git pull` without understanding tab avoid karo jab team strict linear history rakhti hai — wahan `git pull --rebase` prefer hota hai.

### 6) Risks
- `git pull` **merge conflict** la sakta hai beech kaam mein.
- Default `pull` ek extra merge commit bana sakta hai ("Merge branch 'main'..."), jisse history messy lagti hai.

### 7) Best Practices
- Team setting mein `git config --global pull.rebase true` set karke clean history rakho (ya case-by-case `git pull --rebase`).
- Daily routine: pehle `git fetch`, phir `git log origin/main`, phir integrate.
- Pull se pehle `git status` clean rakho.

---

## 3. git merge vs git rebase

### 1) Purpose
Dono do branches ke kaam ko **combine** karte hain. `merge` ek naya "merge commit" banakar dono histories ko jodta hai (history as-it-happened). `rebase` aapke commits ko utha kar doosri branch ke **upar dubara lagata** hai (history looks linear/clean).

### 2) Key Differences

| Point | `git merge` | `git rebase` |
|-------|-------------|--------------|
| History shape | Branchy / non-linear | Linear / straight |
| Naya commit | Merge commit banta hai (non-ff) | Nahi; commits re-write hote hain |
| Commit SHAs | Same rehte hain | **Badal jaate hain** (naye SHAs) |
| Safety on shared branch | Safe | Risky (shared history rewrite) |
| Conflict resolve | Ek baar | Har commit par aa sakta hai |

### 3) Example
Merge:
```bash
git switch main
git merge feature-login
```
Output:
```
Merge made by the 'recursive' strategy.
 login.html | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)
```
History:
```
*   9f8e7d6 (main) Merge branch 'feature-login'
|\
| * 3c2b1a0 Add login form
* | 7a6b5c4 Update header
|/
* 1a2b3c4 Initial commit
```
Rebase (same feature, alag approach):
```bash
git switch feature-login
git rebase main
```
Output:
```
Successfully rebased and updated refs/heads/feature-login.
```
History (linear, naye SHAs):
```
* d4e5f6g (feature-login) Add login form   <- naya SHA
* 7a6b5c4 (main) Update header
* 1a2b3c4 Initial commit
```

### 4) When to Use
- `merge` — jab aap history ka **actual record** rakhna chahte ho, ya branch shared hai.
- `rebase` — jab aap apni **local feature branch** ko clean/linear rakhna chahte ho push karne se pehle.

### 5) When to Avoid
- `rebase` kabhi **mat** karo un commits par jo already **push ho chuke** aur doosre log use kar rahe hain (golden rule of rebase).
- `merge` avoid karo jab team strictly linear history chahti hai aur aap local cleanup kar sakte ho.

### 6) Risks
- Rebase purane commits ke SHAs badal deta hai → doosron ki local copy se mismatch → force push zaroori → data loss ka risk.
- Rebase mid-way conflicts har commit par aa sakte hain (thaka dene wala).

### 7) Best Practices
- **Golden rule:** "Rebase only private/local history; merge shared history."
- Rebase ke baad force karna ho to hamesha `git push --force-with-lease` (plain `--force` nahi) — doosron ka kaam overwrite hone se bachta hai.
- Conflict ke beech `git rebase --abort` se safe wapas aa sakte ho.

---

## 4. git reset vs git revert

### 1) Purpose
Dono "undo" ke liye hain par bilkul alag. `reset` branch pointer ko **peeche** le jaata hai (history ko aage se hata deta hai) — local rewrite. `revert` ek **naya commit** banata hai jo purane commit ke changes ko ulta (undo) kar deta hai — history safe rehti hai.

### 2) Key Differences

| Point | `git reset` | `git revert` |
|-------|-------------|--------------|
| History | Rewrite (commits hata deta hai) | Add (naya "undo" commit) |
| Shared branch par safe? | Nahi | Haan |
| Naya commit? | Nahi | Haan |
| Kaam kahan? | Local history / staging | Public/shared history |
| Recovery | Reflog se | Already safe, naya commit |

### 3) Example
`reset` (local, last commit hatao par changes rakho):
```bash
git log --oneline
```
```
c3d4e5f (HEAD -> main) Oops wrong commit
b2c3d4e Add footer
a1b2c3d Initial commit
```
```bash
git reset --soft HEAD~1
git log --oneline
```
```
b2c3d4e (HEAD -> main) Add footer
a1b2c3d Initial commit
```
(`Oops` commit history se gaya, par uske changes staged reh gaye `--soft` ki wajah se.)

`revert` (shared branch par safe undo):
```bash
git revert c3d4e5f
```
Editor khulega commit message ke liye, phir:
```
[main f6g7h8i] Revert "Oops wrong commit"
 1 file changed, 5 deletions(-)
```
```bash
git log --oneline
```
```
f6g7h8i (HEAD -> main) Revert "Oops wrong commit"
c3d4e5f Oops wrong commit
b2c3d4e Add footer
a1b2c3d Initial commit
```

### 4) When to Use
- `reset` — local, **un-pushed** commits ko clean karne ke liye.
- `revert` — **already-pushed** / shared commit ko safely undo karne ke liye.

### 5) When to Avoid
- `reset --hard` tab avoid karo jab aapke paas unsaved kaam hai (seedha delete ho jaata hai).
- `revert` tab avoid karo jab aap sach mein history se commit **mitana** chahte ho (revert mitata nahi, upar naya commit lagata hai).

### 6) Risks
- `git reset --hard` **destructive** hai — working directory changes bina warning delete. Recovery sirf reflog se (agar commit tha).
- Pushed commit par `reset` + force push doosron ka kaam tod sakta hai.

### 7) Best Practices
- Pushed/shared history ke liye hamesha `revert`.
- `reset --hard` se pehle `git stash` ya `git branch backup` bana lo.
- `--soft` (commit undo, changes staged) vs `--mixed` (default, changes unstaged) vs `--hard` (sab gaya) — teeno ka farak yaad rakho.

---

## 5. git restore vs git reset

### 1) Purpose
Modern Git mein `git restore` specifically **files** ko wapas laane / unstage karne ke liye banaya gaya (clear, focused). `git reset` ek purana multi-purpose tool hai jo branch pointer + staging + working dir sab ko affect kar sakta hai. Restore safer aur beginner-friendly hai.

### 2) Key Differences

| Point | `git restore` | `git reset` |
|-------|---------------|-------------|
| Mainly kiske liye | File-level undo / unstage | Commit pointer + staging |
| Branch pointer move? | Nahi | Haan (kar sakta hai) |
| Beginner-friendly? | Haan (focused) | Nahi (confusing, overloaded) |
| Unstage karna | `git restore --staged <file>` | `git reset <file>` |
| Discard file changes | `git restore <file>` | `git reset --hard` (poora!) |

### 3) Example
File unstage karna (dono tareeke):
```bash
git add app.js
git restore --staged app.js      # modern, clear
# ya purana tareeka:
git reset app.js
```
Dono ke baad:
```bash
git status -s
```
```
 M app.js
```
(File ab unstaged hai par changes safe hain.)

Working directory ke changes discard karna (sirf ek file):
```bash
git restore app.js
```
(No output; file last committed version par wapas. **Changes gaye** — careful.)

Reset se pointer move (whole commit):
```bash
git reset --hard HEAD~1
```
```
HEAD is now at a1b2c3d Initial commit
```

### 4) When to Use
- `git restore` — ek ya kuch **files** ko unstage ya discard karna. Daily safe use.
- `git reset` — **commit-level** operations (branch ko peeche le jaana, bulk unstage).

### 5) When to Avoid
- `git restore <file>` avoid karo (ya backup lo) jab un changes ki zaroorat ho — woh wapas nahi aayenge.
- `git reset` ko file-unstage ke liye use karna avoid karo agar aap confuse hote ho — `restore --staged` zyada clear hai.

### 6) Risks
- `git restore <file>` uncommitted changes **permanently** delete kar deta hai (koi commit nahi tha to reflog bhi nahi bachata).
- `git reset --hard` poore working tree ko wipe kar sakta hai — bada risk.

### 7) Best Practices
- Modern workflow: unstage = `git restore --staged`, discard = `git restore`, commit-undo = `git reset`.
- Discard karne se pehle `git diff` dekh lo (kya kho rahe ho).
- Important experiment ke liye pehle `git stash` — restore se safe.

---

## 6. git switch vs git checkout

### 1) Purpose
`git switch` (Git 2.23+) specifically **branches** change / create karne ke liye banaya gaya — clear aur safe. `git checkout` purana overloaded command hai jo branch switch bhi karta hai, file restore bhi, aur commit checkout bhi — isliye confusing.

### 2) Key Differences

| Point | `git switch` | `git checkout` |
|-------|--------------|----------------|
| Kaam | Sirf branch switch/create | Branch + file restore + commit checkout |
| Clarity | High (focused) | Low (overloaded) |
| New branch | `git switch -c name` | `git checkout -b name` |
| File restore | Nahi (`restore` use karo) | Haan (purana tareeka) |
| Detached HEAD | `git switch --detach` | `git checkout <sha>` |

### 3) Example
Branch banao aur switch karo:
```bash
git switch -c feature-navbar
```
```
Switched to a new branch 'feature-navbar'
```
Wapas main par:
```bash
git switch main
```
```
Switched to branch 'main'
```
Purana equivalent:
```bash
git checkout -b feature-navbar     # same kaam, purana syntax
git checkout main
```

### 4) When to Use
- `git switch` — har branch operation ke liye (modern, recommended).
- `git checkout` — tab jab purane tutorials follow kar rahe ho ya ek hi command se file+branch dono chahiye (rare).

### 5) When to Avoid
- `git checkout <file>` ko file-discard ke liye use karna avoid karo — `git restore` zyada safe aur clear hai.
- Beginners ke liye `git checkout` overload confusing hai — jahan ho sake `switch`/`restore` use karo.

### 6) Risks
- `git checkout <file>` galti se file ke changes discard kar deta hai (same risk jaisa restore).
- `git checkout <sha>` bina samjhe **detached HEAD** mein daal deta hai — naye commits "lost" ho sakte hain agar branch na banayi.

### 7) Best Practices
- Modern Git: `switch` for branches, `restore` for files. Yaad rakhne mein aasaan.
- Detached HEAD mein experiment karna ho to turant `git switch -c temp` se branch bana lo.
- Team ko bhi modern commands sikhao — kam galtiyan.

---

## 7. git stash apply vs git stash pop

### 1) Purpose
Dono ek stashed (side mein rakhe) changes ko wapas working directory mein laate hain. `apply` stash ko wapas laata hai par **list mein rakhta** hai (reusable). `pop` wapas laata hai aur phir stash ko **list se hata** deta hai (apply + drop).

### 2) Key Differences

| Point | `git stash apply` | `git stash pop` |
|-------|-------------------|-----------------|
| Formula | apply only | apply + drop |
| Stash list mein rehta? | Haan | Nahi (hat jaata) |
| Reuse possible? | Haan (multiple branches) | Nahi (ek baar) |
| Conflict par kya? | Stash safe rehta | Stash **safe reh jaata** (drop nahi hota jab tak clean apply na ho) |

### 3) Example
```bash
git stash list
```
```
stash@{0}: WIP on main: a1b2c3d Add header
```
Apply (stash reh jaata):
```bash
git stash apply
```
```
On branch main
Changes not staged for commit:
  modified:   style.css
```
```bash
git stash list
```
```
stash@{0}: WIP on main: a1b2c3d Add header
```
(Abhi bhi list mein — reuse kar sakte ho.)

Pop (apply + remove):
```bash
git stash pop
```
```
On branch main
Changes not staged for commit:
  modified:   style.css
Dropped refs/stash@{0} (f6g7h8i9...)
```
```bash
git stash list
```
```
(empty)
```

### 4) When to Use
- `git stash pop` — normal case, jab stash sirf ek baar chahiye.
- `git stash apply` — jab same stash ko **multiple branches** par lagana ho, ya safety ke liye list mein rakhna ho.

### 5) When to Avoid
- `git stash pop` avoid karo jab conflict ka darr ho aur aap stash ko safe rakhna chahte ho — `apply` behtar.
- `apply` ke baad manually `git stash drop` bhoolna avoid karo (warna list bharti rehti).

### 6) Risks
- `pop` ke time conflict aaye to confusion — par Git tab stash **drop nahi karta**, taaki data safe rahe. (Myth: "pop conflict mein stash gaya" — galat.)
- Bahut saari stashes jama ho jaayein to kaun-si kaun-si bhool jaate ho.

### 7) Best Practices
- Stash karte waqt message do: `git stash push -m "navbar WIP"`.
- Safe habit: pehle `git stash apply`, verify karo sab theek, phir `git stash drop`.
- `git stash list` regularly saaf rakho.

---

## 8. git branch -d vs git branch -D

### 1) Purpose
Dono ek local branch delete karte hain. `-d` (small) **safe** delete hai — sirf tab chalega jab branch already merge ho chuki ho. `-D` (capital) **force** delete hai — merge ho ya na ho, bina pooche delete.

### 2) Key Differences

| Point | `git branch -d` | `git branch -D` |
|-------|-----------------|-----------------|
| Type | Safe delete | Force delete |
| Unmerged branch? | **Rokta hai** (error deta) | Delete kar deta |
| Data loss risk | Kam | Zyada (unmerged kaam gum sakta) |
| Full form | `--delete` | `--delete --force` |

### 3) Example
Safe delete (merged branch):
```bash
git branch -d feature-done
```
```
Deleted branch feature-done (was a1b2c3d).
```
Unmerged branch par safe delete try:
```bash
git branch -d feature-wip
```
```
error: The branch 'feature-wip' is not fully merged.
If you are sure you want to delete it, run 'git branch -D feature-wip'.
```
Force delete:
```bash
git branch -D feature-wip
```
```
Deleted branch feature-wip (was e4f5g6h).
```

### 4) When to Use
- `-d` — normal cleanup, jab branch ka kaam merge ho chuka.
- `-D` — jab aap pakka jaante ho branch ka kaam ab nahi chahiye (abandoned experiment).

### 5) When to Avoid
- `-D` avoid karo jab aapko confirm nahi ki us branch ka kaam kahin aur hai ya nahi.
- `-d` tab avoid nahi karna — woh default honi chahiye.

### 6) Risks
- `-D` se unmerged commits "lost" ho sakte hain. (Par 90 din tak `git reflog` se recover ho sakte hain agar SHA mil jaaye.)
- Galat branch ka naam type karke force delete — careful rehna.

### 7) Best Practices
- Default hamesha `-d`; sirf zaroorat par `-D`.
- Force delete se pehle `git log branch-name --oneline` dekh lo kya kaam hai.
- Delete kiye branch ka SHA output se note kar lo (recovery ke liye kaam aata).

---

## 9. git commit vs git push

### 1) Purpose
`git commit` aapke staged changes ko **local repository** mein permanently save karta hai (ek snapshot + message). `git push` un local commits ko **remote** (GitHub) par bhejta hai taaki backup ho aur team dekh sake. Commit = local, Push = share.

### 2) Key Differences

| Point | `git commit` | `git push` |
|-------|--------------|------------|
| Kahan save | Local repo | Remote (GitHub) |
| Internet chahiye? | Nahi | Haan |
| Kisko dikhega | Sirf aapko | Poori team |
| Order | Pehle | Baad mein (commit ke baad) |
| Undo | `reset`/`revert` local | Already-pushed → `revert` |

### 3) Example
Commit:
```bash
git add -A
git commit -m "Add contact form"
```
```
[main a1b2c3d] Add contact form
 1 file changed, 15 insertions(+)
```
Abhi yeh sirf aapke paas hai. Push:
```bash
git push origin main
```
```
Enumerating objects: 5, done.
Counting objects: 100% (5/5), done.
Writing objects: 100% (3/3), 412 bytes | 412.00 KiB/s, done.
To github.com:acme/student-portfolio.git
   e4f5g6h..a1b2c3d  main -> main
```
Ab GitHub par bhi dikh raha hai.

### 4) When to Use
- `git commit` — jab bhi ek logical chunk of work complete ho (chhote, meaningful commits).
- `git push` — jab aap kaam share/backup karne ko ready ho (din mein kai baar theek hai).

### 5) When to Avoid
- `git push` avoid karo jab commits abhi half-baked / experimental hain aur shared branch par hain.
- Direct `main` par push avoid karo jab team feature-branch + PR workflow follow karti hai.

### 6) Risks
- Commit sirf local hai — agar laptop kharab ho jaaye to un-pushed kaam gayab. (Isliye regularly push karo.)
- Push se pehle pull na karna → "non-fast-forward rejected" error (dekho troubleshooting file).

### 7) Best Practices
- Chhote, focused commits with clear messages. Phir regular push.
- Pehli baar: `git push -u origin main` (upstream set ho jaata, aage sirf `git push`).
- Push se pehle `git fetch`/`git pull` karke up-to-date raho.

---

## 10. git clone vs git init

### 1) Purpose
`git init` ek **naya khaali** Git repository banata hai current folder mein (scratch se project). `git clone` ek **already-existing** remote repository ki poori copy (history + files) aapke computer par download karta hai.

### 2) Key Differences

| Point | `git init` | `git clone` |
|-------|------------|-------------|
| Starting point | Khaali / existing local folder | Remote URL |
| History | Koi nahi (fresh) | Poori history download |
| Remote set? | Nahi (manually add karna) | Haan (`origin` auto-set) |
| Internet chahiye? | Nahi | Haan |
| Use case | Naya project start | Existing project par kaam |

### 3) Example
`git init`:
```bash
mkdir student-portfolio && cd student-portfolio
git init
```
```
Initialized empty Git repository in /home/user/student-portfolio/.git/
```
```bash
git remote -v
```
```
(no output — koi remote nahi)
```
`git clone`:
```bash
git clone https://github.com/acme/student-portfolio.git
```
```
Cloning into 'student-portfolio'...
remote: Enumerating objects: 42, done.
remote: Counting objects: 100% (42/42), done.
Receiving objects: 100% (42/42), 8.21 KiB | 8.21 MiB/s, done.
Resolving deltas: 100% (10/10), done.
```
```bash
cd student-portfolio && git remote -v
```
```
origin  https://github.com/acme/student-portfolio.git (fetch)
origin  https://github.com/acme/student-portfolio.git (push)
```

### 4) When to Use
- `git init` — bilkul **naya** project jo abhi kahin exist nahi karta.
- `git clone` — kisi existing project (team ka, open-source, apna GitHub repo) par kaam shuru karne ke liye.

### 5) When to Avoid
- `git init` avoid karo us folder mein jo **already** ek repo hai (`fatal: ... already exists` jaisa confusion, ya nested repo).
- `git clone` avoid karo jab aapke paas remote URL nahi / offline ho.

### 6) Risks
- `git init` galat folder mein chala do to home directory ya bada folder repo ban sakta — careful `pwd` check karo.
- `git clone` bade repos ke liye bahut data/time le sakta (shallow clone `--depth 1` se bach sakte ho).

### 7) Best Practices
- `git init` ke baad turant pehla commit + remote add + push karke backup karo.
- Clone karte waqt SSH (`git@github.com:...`) prefer karo agar frequent push/pull karna ho (auth aasaan).
- Bade repo ke liye `git clone --depth 1` (shallow) se time/space bachao jab full history na chahiye.

---

> **Yaad rakho:** In commands ka farak samajhna "Git confident" developer banne ka pehla kadam hai. Jab bhi doubt ho — pehle `git status` aur `git log --oneline` chalao, phir decide karo. Risky commands (`reset --hard`, `-D`, force push) se pehle backup ya `--force-with-lease`.
