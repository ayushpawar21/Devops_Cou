# Module 11 — Remote Commands

> **Level 3 — Branching, Merging & GitHub**
> Language: **Simple Hinglish**
> Project: **`student-portfolio`**
> Framework: har command 20-step + BEFORE → COMMAND → OUTPUT → AFTER → WHY block ke saath.

---

## 0. Is Module Se Pehle Kahan The? (Continuity)

- Local `student-portfolio` mein commits + ek merged `feature` branch hai (Module 8–9).
- Module 10 mein humne GitHub par **khaali** repo banayi: `https://github.com/your-username/student-portfolio` aur local mein `README.md` commit kiya.

Ab do repository hain jo **ek dusre ko jaanti tak nahi**:

```
LOCAL (laptop)                         REMOTE (GitHub)
student-portfolio/.git                 github.com/your-username/student-portfolio
  commits + README (committed)           khaali (no commits)
          │                                      │
          └──────────  ??? abhi connection nahi  ┘
```

Is module ka kaam: **connect karo → push karo → fetch/pull samjho**.

---

## 1. Local vs Remote Repository — Base Concept

| | **Local Repository** | **Remote Repository** |
|---|----------------------|------------------------|
| Kahan? | Aapke computer par (`.git` folder) | Server par (GitHub/GitLab) |
| Kisne banaya? | `git init` (Module 4) | GitHub web "New repository" (Module 10) |
| Internet? | Nahi chahiye | Chahiye (upload/download) |
| Kaun use karta? | Sirf aap | Poori team / duniya |
| Kaam | Roz ka commit/branch/merge | Backup + sharing + collaboration |

**Diagram — data kaise move hota hai:**

```
         LOCAL (aapka computer)                    REMOTE ("origin" @ GitHub)
 ┌──────────────────────────────────────┐
 │ Working Dir → Staging → Local Repo    │
 │   (edit)      (git add)  (git commit) │
 │                                       │
 │                          ──git push──────────►  Remote Repo
 │                          ◄──git fetch───────────  (download, merge NAHI)
 │   Local Repo + Working   ◄──git pull────────────  (fetch + merge, ek saath)
 └──────────────────────────────────────┘
                          git clone: Remote → Local (poori copy, pehli baar)
```

**Yaad rakho:**
- **push** = local commits **upload** (bhejo).
- **fetch** = remote changes **download** (laao) — par merge mat karo.
- **pull** = fetch **+** merge (laao aur mila do).
- **clone** = poora remote repo pehli baar **download** karke nayi local copy banao.

---

## 2. `git remote` aur `git remote -v`

```
COMMAND:            git remote   |   git remote -v
PURPOSE:            Local repo se jude remote repositories ke "naam" dekhna.
WHY:                Jaanne ke liye ki aapka local kis GitHub repo se connected hai (aur URL kya hai).
```

### (1) Command Name
`git remote` / `git remote -v`

### (2) Introduction
`git remote` dikhata hai aapke local repo ke paas kaun-kaun se remote **bookmarks** (short names) hain. `-v` (verbose) unke **actual URL** bhi dikhata hai.

### (3) Why Do We Need This?
Ek local repo kai remotes se juda ho sakta hai (e.g. `origin`, `upstream`). Yeh command batati hai "main kahan push/pull kar raha hoon".

### (4) Real-Life Analogy
Phone contacts jaise: `origin` ek **contact name** hai, uska URL ek **phone number**. `git remote` naam dikhata hai, `-v` number (URL) bhi.

### (5) Syntax
```
git remote
git remote -v
```

### (6) Syntax Breakdown
- `git remote` → saare remote short-names list karo.
- `-v` → `--verbose`, naam ke saath fetch/push URL dikhao.

### (7) Prerequisites
- Ek Git repo ke andar hona (`.git` ho).

### (8) BEFORE STATE
Abhi `student-portfolio` kisi remote se connected **nahi** hai.

### (9) Exact Command
```
cd student-portfolio
git remote -v
```

### (10) EXPECTED OUTPUT
```
(kuch nahi — khaali output)
```
> Abhi koi remote nahi, isliye output **blank** hai. (Yeh error nahi hai.)

### (11) AFTER STATE
Kuch change nahi — yeh sirf **read-only** command hai. Humne confirm kar liya ki koi remote nahi.

### (12) Internal Working
Git `.git/config` file padhta hai. Remotes wahan `[remote "origin"]` jaise blocks mein likhe hote hain. Abhi koi block nahi.

### (13) Visual Flow
```
git remote -v  ──►  .git/config padho  ──►  remote blocks print karo
```

### (14) Variations
- `git remote` → sirf naam.
- `git remote -v` → naam + URL (fetch & push).
- `git remote show origin` → ek remote ki full detail (branches, tracking).
- `git remote rename old new` → naam badlo.
- `git remote remove origin` → remote hatao.

### (15) Real-World Use Case
Naye machine par repo clone karne ke baad developer `git remote -v` chala ke confirm karta hai ki push kahan jaayega.

### (16) Common Mistakes
- Khaali output ko "error" samajh lena (yeh normal hai jab remote na ho).
- `origin` ko Git ka keyword samajhna — `origin` sirf ek **default naam** hai (aap kuch bhi rakh sakte ho).

### (17) Troubleshooting
- `fatal: not a git repository` → aap repo folder ke bahar ho; `cd` karo repo mein.

### (18) Best Practices
- Push se pehle `git remote -v` se confirm karo URL sahi hai (galti se kisi aur repo par push na ho jaaye).

### (19) Student Practice
- Easy: `git remote` chalao, output batao.
- Medium: `git remote -v` aur `git remote` ka farak likho.
- Challenging: `git remote show origin` ka output kab khaali hoga?

### (20) Interview Prep
- Q: `origin` kya hai? → A: remote repo ka default short name (koi keyword nahi).
- Q: `git remote` vs `git remote -v`? → A: `-v` URL bhi dikhata hai.
- Scenario: do remotes `origin` aur `upstream` kab? → Fork workflow: `origin` = aapka fork, `upstream` = original repo.

---

## 3. `git remote add origin <url>`

```
COMMAND:            git remote add origin https://github.com/your-username/student-portfolio.git
PURPOSE:            Local repo ko GitHub wali remote repo se jodna (connection banana).
WHY:                Jab tak connection na ho, push/pull nahi kar sakte.
```

### (1) Command Name
`git remote add origin <url>`

### (2) Introduction
Yeh ek **bookmark** banata hai: naam `origin` ko diye gaye GitHub URL se jodta hai. Ab se "origin" bolne par Git samjhega "wo GitHub repo".

### (3) Why?
Local aur remote ek-dusre ko nahi jaante (Section 0). Yeh command unke beech **pehla link** banati hai.

### (4) Analogy
Naye dost ka number phone mein **"Ravi"** naam se save karna. Ab har baar number nahi, sirf "Ravi" bolna kaafi.

### (5) Syntax
```
git remote add <name> <url>
```

### (6) Syntax Breakdown
- `git remote add` → naya remote jodo.
- `<name>` → short name, convention `origin` (aapki main remote).
- `<url>` → GitHub repo ka link. HTTPS (`https://.../repo.git`) ya SSH (`git@github.com:.../repo.git`).

### (7) Prerequisites
- Local Git repo ho.
- GitHub par repo ban chuki ho (Module 10) aur uski URL paas ho.

### (8) BEFORE STATE
```
$ git remote -v
(khaali)
```

### (9) Exact Command
```
git remote add origin https://github.com/your-username/student-portfolio.git
```
> SSH use kar rahe ho to:
> ```
> git remote add origin git@github.com:your-username/student-portfolio.git
> ```

### (10) EXPECTED OUTPUT
```
(koi output nahi — success par kuch print nahi hota)
```

### (11) AFTER STATE
```
$ git remote -v
origin  https://github.com/your-username/student-portfolio.git (fetch)
origin  https://github.com/your-username/student-portfolio.git (push)
```
Ab local repo `origin` ko jaanta hai.

### (12) Internal Working
Git `.git/config` mein yeh block likhta hai:
```
[remote "origin"]
    url = https://github.com/your-username/student-portfolio.git
    fetch = +refs/heads/*:refs/remotes/origin/*
```
(Abhi sirf config entry — koi data transfer nahi hua.)

### (13) Visual Flow
```
LOCAL  ──(remote add origin)──►  bookmark "origin" = GitHub URL
(abhi sirf naam saved; push alag step)
```

### (14) Variations
- `git remote set-url origin <new-url>` → URL badlo (Section 4).
- `git remote remove origin` → hatao.
- `git remote rename origin upstream` → rename.
- Koi bhi naam: `git remote add upstream <url>` (fork workflow).

### (15) Real-World Use Case
Existing local project ko pehli baar GitHub par daalne se pehle `remote add origin` karte hain, phir `push -u`.

### (16) Common Mistakes
- `origin` **do baar** add karna → `error: remote origin already exists.` (tab `set-url` use karo).
- URL mein `.git` bhool jaana (chalta hai phir bhi, par convention `.git` hai).
- Galat URL (typo) → push ke time error.

### (17) Troubleshooting
- `remote origin already exists` → `git remote set-url origin <url>` se badlo, ya `git remote remove origin` phir dubara add.

### (18) Best Practices
- Main remote ka naam `origin` hi rakho (standard).
- HTTPS vs SSH soch ke chuno (Module 10 Section 4).

### (19) Student Practice
- Easy: apni repo mein `origin` add karo, `-v` se verify.
- Medium: HTTPS se SSH par switch karo (hint: `set-url`).
- Challenging: ek dusra remote `upstream` add karke dono list karo.

### (20) Interview Prep
- Q: `remote add` ke baad data upload hota hai? → A: Nahi, sirf config link; upload `push` par.
- Q: `origin` zaroori naam hai? → A: Nahi, convention hai.
- Scenario: "remote origin already exists" aaye to? → `set-url`.

---

## 4. `git remote set-url origin <new-url>`

```
COMMAND:            git remote set-url origin git@github.com:your-username/student-portfolio.git
PURPOSE:            Pehle se jude remote ki URL badalna (bina remove+add kiye).
WHY:                HTTPS↔SSH switch, repo rename, ya username change hone par.
```

### (1) Command Name
`git remote set-url origin <new-url>`

### (2) Introduction
Existing remote (`origin`) ki URL ko nayi URL se replace karta hai.

### (3) Why?
Kabhi aap HTTPS (PAT jhanjhat) se SSH par jaana chahte ho, ya repo/username badal gaya. Remove+add ke bajaye ek command.

### (4) Analogy
Contact "Ravi" ka **naya number** update karna — naam wahi, number badal gaya.

### (5) Syntax
```
git remote set-url <name> <new-url>
```

### (6) Syntax Breakdown
- `set-url` → URL badlo.
- `<name>` → `origin`.
- `<new-url>` → nayi URL.

### (7) Prerequisites
- `origin` pehle se exist karta ho.

### (8) BEFORE STATE
```
$ git remote -v
origin  https://github.com/your-username/student-portfolio.git (fetch)
origin  https://github.com/your-username/student-portfolio.git (push)
```

### (9) Exact Command
```
git remote set-url origin git@github.com:your-username/student-portfolio.git
```

### (10) EXPECTED OUTPUT
```
(koi output nahi)
```

### (11) AFTER STATE
```
$ git remote -v
origin  git@github.com:your-username/student-portfolio.git (fetch)
origin  git@github.com:your-username/student-portfolio.git (push)
```
URL HTTPS se SSH ho gayi.

### (12) Internal Working
`.git/config` ke `[remote "origin"]` block ki `url` line overwrite hoti hai.

### (13) Visual Flow
```
origin: https URL  ──(set-url)──►  origin: ssh URL
```

### (14) Variations
- `--push` → sirf push URL alag set karo: `git remote set-url --push origin <url>`.
- `--add` → extra push URL jodo (ek saath 2 jagah push — advanced).

### (15) Real-World Use Case
Team PAT se tang aakar SSH par shift karti hai → `set-url` se sabki local URLs update.

### (16) Common Mistakes
- Jab remote exist hi nahi karta tab `set-url` → error (tab `add` chahiye).
- Typo URL → push fail.

### (17) Troubleshooting
- `No such remote 'origin'` → pehle `git remote add origin <url>` karo.

### (18) Best Practices
- Switch ke baad `git remote -v` se verify.
- SSH par jao to pehle `ssh -T git@github.com` test karo (Module 10).

### (19) Student Practice
- Easy: HTTPS → SSH switch karo.
- Medium: wapas SSH → HTTPS.
- Challenging: `--push` se alag push URL set karo, `-v` output samjho.

### (20) Interview Prep
- Q: `set-url` vs `remove+add`? → A: `set-url` ek step, config safe.
- Q: HTTPS→SSH kyun? → A: baar-baar PAT na daalna pade.
- Scenario: repo rename hua GitHub par, push fail → `set-url` se nayi URL.

---

## 5. `git clone <url>`

```
COMMAND:            git clone https://github.com/your-username/student-portfolio.git
PURPOSE:            Remote repo ki poori copy pehli baar apne computer par download karna.
WHY:                Kisi existing GitHub repo par kaam shuru karne ka pehla step.
```

> **Dhyan:** Hamari `student-portfolio` to pehle se local hai, isliye hum **clone nahi** karenge (hum `remote add` + `push` karenge). `clone` tab use hota hai jab repo sirf remote par ho aur aapke paas local copy na ho (e.g. nayi machine, ya kisi aur ka repo). Yahan demo ke liye ek alag folder maan ke dikhate hain.

### (1) Command Name
`git clone <url>`

### (2) Introduction
Ek command mein: remote repo download + nayi local folder banana + `.git` history laana + `origin` **automatically** set + default branch checkout.

### (3) Why?
Jo repo pehle se GitHub par hai uspe kaam karne ke liye use local laana padta hai.

### (4) Analogy
Google Drive se poora folder (sari history ke saath) **download** karna, aur woh automatically aapke source se linked rehta hai.

### (5) Syntax
```
git clone <url> [folder-name]
```

### (6) Syntax Breakdown
- `git clone` → download + setup.
- `<url>` → repo URL (HTTPS ya SSH).
- `[folder-name]` → optional; na do to repo ke naam ka folder banta hai.

### (7) Prerequisites
- URL paas ho; access ho (private ho to auth).
- Us jagah same naam ka folder na ho.

### (8) BEFORE STATE
```
$ ls
(student-portfolio local yahan nahi — maan lo nayi/khaali jagah)
```

### (9) Exact Command
```
git clone https://github.com/your-username/student-portfolio.git
```

### (10) EXPECTED OUTPUT (illustrative)
```
Cloning into 'student-portfolio'...
remote: Enumerating objects: 12, done.
remote: Counting objects: 100% (12/12), done.
remote: Compressing objects: 100% (8/8), done.
remote: Total 12 (delta 1), reused 0 (delta 0), pack-reused 0
Receiving objects: 100% (12/12), 4.21 KiB | 4.21 MiB/s, done.
Resolving deltas: 100% (1/1), done.
```

### (11) AFTER STATE
```
$ ls
student-portfolio
$ cd student-portfolio && git remote -v
origin  https://github.com/your-username/student-portfolio.git (fetch)
origin  https://github.com/your-username/student-portfolio.git (push)
$ git log --oneline
a1b2c3d (HEAD -> main, origin/main) Add README with project info
...
```
Poori history + `origin` auto-set + `main` checked out.

### (12) Internal Working
Git: naya folder + `.git` banata, saare objects download, `origin` config likhta, remote-tracking branch `origin/main` set, default branch checkout karta.

### (13) Visual Flow
```
REMOTE (GitHub)  ──git clone──►  nayi LOCAL folder (full history + origin set)
```

### (14) Variations
- `git clone <url> myfolder` → custom folder naam.
- `git clone --branch dev <url>` → ek specific branch checkout.
- `git clone --depth 1 <url>` → **shallow** (sirf latest commit, fast, bade repos ke liye).
- `git clone --bare <url>` → bina working files (server/mirror).

### (15) Real-World Use Case
Nayi job: `git clone` se company ka repo laptop par; fir `npm install` etc.

### (16) Common Mistakes
- `clone` ko bar-bar chalana (sirf **pehli baar**; baad mein `pull`).
- Already-local repo ko clone karna (duplicate; hamare case mein galat).
- `clone` ke baad `remote add` karna (clone already set kar deta hai).

### (17) Troubleshooting
- `Permission denied (publickey)` → SSH key setup theek nahi (Module 10 4B).
- `Repository not found` → galat URL ya private repo bina access.
- `destination path already exists` → folder pehle se hai; naam do ya hatao.

### (18) Best Practices
- Private repos SSH se clone karo (aaram).
- Bade repos par `--depth 1` jab poori history na chahiye.

### (19) Student Practice
- Easy: apni repo ko kisi alag folder mein clone karo.
- Medium: `git clone <url> my-copy` se custom naam.
- Challenging: `--depth 1` clone ka `git log` kaise alag dikhega?

### (20) Interview Prep
- Q: `clone` vs `init`? → A: `init` khaali naya repo; `clone` existing remote ki copy + history + origin.
- Q: clone origin set karta hai? → A: Haan, automatically.
- Scenario: nayi machine par kaam shuru → `git clone`.

---

## 6. `git push` aur `git push -u origin main` / `--set-upstream`

```
COMMAND:            git push   |   git push -u origin main   |   git push --set-upstream origin main
PURPOSE:            Local commits ko remote (GitHub) par upload karna.
WHY:                Backup + team ko aapke commits dikhein. "-u" pehli baar upstream link set karta hai.
```

> `git push -u origin main` aur `git push --set-upstream origin main` **bilkul same** hain — `-u` sirf `--set-upstream` ka short form hai.

### (1) Command Name
`git push`, `git push -u origin main` (= `--set-upstream`)

### (2) Introduction
`push` aapke local commits remote par bhejta hai. **Pehli baar** `-u` lagate hain taaki local branch `main` ko remote `origin/main` se **link** (upstream) kar dein; uske baad sirf `git push` kaafi.

### (3) Why?
Commit (Module 6) sirf **local** rehta hai. Jab tak push na karo, GitHub par kuch nahi aata, na backup, na team ko dikhta.

### (4) Analogy
Local commit = essay apne computer par **save** karna. Push = usko **email/upload** kar dena taaki sabke paas pahunche.

### (5) Syntax
```
git push                          # upstream set ho to kaafi
git push <remote> <branch>        # e.g. git push origin main
git push -u <remote> <branch>     # pehli baar: upload + upstream link
```

### (6) Syntax Breakdown
- `git push` → upload.
- `<remote>` → `origin`.
- `<branch>` → `main` (jo bhejni hai).
- `-u` / `--set-upstream` → is local branch ko us remote branch se permanently jodo (taaki future mein sirf `git push`/`git pull` chale).

### (7) Prerequisites
- `origin` set ho (`remote add`).
- Kam se kam ek commit ho.
- Authentication ready (PAT/SSH — Module 10).

### (8) BEFORE STATE
```
$ git remote -v
origin  https://github.com/your-username/student-portfolio.git (fetch)
origin  https://github.com/your-username/student-portfolio.git (push)

$ git log --oneline
a1b2c3d (HEAD -> main) Add README with project info
f4e5d6c Merge branch 'feature'
...
```
GitHub repo abhi **khaali** (Module 10 mein bina README banayi thi).

### (9) Exact Command
```
git push -u origin main
```
> HTTPS par pehli baar auth maangega:
> ```
> Username for 'https://github.com': your-username
> Password for 'https://your-username@github.com': ghp_xxxxxxxxxxxxxxxxxxxx   ← PAT, password NAHI
> ```

### (10) EXPECTED OUTPUT (illustrative)
```
Enumerating objects: 15, done.
Counting objects: 100% (15/15), done.
Delta compression using up to 8 threads
Compressing objects: 100% (10/10), done.
Writing objects: 100% (15/15), 5.03 KiB | 5.03 MiB/s, done.
Total 15 (delta 2), reused 0 (delta 0), pack-reused 0
remote: Resolving deltas: 100% (2/2), done.
To https://github.com/your-username/student-portfolio.git
 * [new branch]      main -> main
branch 'main' set up to track 'origin/main'.
```

### (11) AFTER STATE
- GitHub par refresh karo → saari files (README, index.html, style.css, about.html) + commits dikhte hain.
- Local:
```
$ git log --oneline
a1b2c3d (HEAD -> main, origin/main) Add README with project info
...
```
`origin/main` ab local ke barabar. Upstream set. Ab sirf `git push` kaafi.

### (12) Internal Working
Git local aur remote ke beech **missing commits** ka diff nikalta hai, unke objects compress karke bhejta hai, remote `main` ko aage badhata hai (fast-forward). `-u` se `.git/config` mein branch ki `merge`/`remote` lines likhti hain (upstream tracking).

### (13) Visual Flow
```
LOCAL main (a1b2c3d)  ──git push -u origin main──►  REMOTE main (a1b2c3d)
                                                     + local 'main' ⇄ 'origin/main' linked
```

### (14) Variations
- `git push` → upstream set hone par.
- `git push origin main` → explicit.
- `git push -u origin main` / `--set-upstream` → pehli baar link.
- `git push origin --all` → saari branches.
- `git push origin --tags` → tags bhi.
- `git push origin --delete branchname` → remote branch delete.
- `git push --force-with-lease` → **safe force** (rewrite ke baad; `--force` se behtar — Module 14 mein). ⚠️ `--force` risky.

### (15) Real-World Use Case
Roz: kaam → `add` → `commit` → `git push`. Feature branch: `git push -u origin feature-x` phir GitHub par **Pull Request** (Module 10).

### (16) Common Mistakes
- "`git commit` ke baad GitHub par aa gaya" samajhna — **nahi**, push zaroori.
- Pehli baar `-u` bhoolna → har baar `origin main` likhna padta hai.
- PAT ki jagah password daalna → auth fail (Module 10).

### (17) Troubleshooting
- `! [rejected] ... (fetch first / non-fast-forward)` → remote par aapse naye commits hain; pehle `git pull`, phir push.
- `Authentication failed` → PAT/SSH galat (Module 10).
- `src refspec main does not match any` → abhi koi commit nahi, ya branch naam galat.
- `no upstream branch` → `git push -u origin main` chalao.

### (18) Best Practices
- Push se pehle `git status` + `git log` check.
- Shared branches par **kabhi `--force` mat** karo; zaroori ho to `--force-with-lease`.
- Chhote, baar-baar push (bade blobs avoid).

### (19) Student Practice
- Easy: `student-portfolio` ko `git push -u origin main` se GitHub par daalo, web par verify.
- Medium: nayi branch `add-contact` push karo (`-u`), GitHub par branch dikhao.
- Challenging: ek commit karo, `git push` (bina origin main) chalao — ab kaam kyun kiya? (upstream set tha).

### (20) Interview Prep
- Q: `commit` vs `push`? → A: commit local save; push remote upload.
- Q: `-u` kya karta hai? → A: upstream link; future `push`/`pull` chhote.
- Q: `--force` vs `--force-with-lease`? → A: lease pehle check karta hai kisi aur ka kaam overwrite to nahi ho raha — safer.
- Scenario: push rejected non-fast-forward → `pull` phir `push`.

---

## 7. `git fetch`

```
COMMAND:            git fetch   |   git fetch origin
PURPOSE:            Remote ke naye commits DOWNLOAD karna — par working files ko abhi NAHI badalna.
WHY:                Pehle dekho remote par kya naya aaya, bina apne kaam ko disturb kiye.
```

### (1) Command Name
`git fetch` / `git fetch origin`

### (2) Introduction
Remote ke naye commits/branches local mein laata hai aur **remote-tracking branches** (`origin/main`) ko update karta hai — par aapki **current branch / working files ko haath nahi lagata**.

### (3) Why?
Safe update: pehle **dekhna** chahte ho ki team ne kya push kiya, phir decide karo merge karna hai ya nahi.

### (4) Analogy
Courier aapke **mailbox** mein parcel rakh gaya (download ho gaya), par aapne abhi **ghar ke andar (working files)** nahi laaya. Jab chaho kholo (merge).

### (5) Syntax
```
git fetch
git fetch <remote>
git fetch <remote> <branch>
```

### (6) Syntax Breakdown
- `git fetch` → saare configured remotes se updates.
- `<remote>` → `origin`.
- `<branch>` → sirf ek branch.

### (7) Prerequisites
- Remote set + internet.

### (8) BEFORE STATE
Maan lo kisi teammate (ya aapne web par README edit karke) ek naya commit remote par daala. Local ko abhi pata nahi:
```
$ git log --oneline
a1b2c3d (HEAD -> main, origin/main) Add README with project info
```

### (9) Exact Command
```
git fetch origin
```

### (10) EXPECTED OUTPUT (illustrative)
```
remote: Enumerating objects: 5, done.
remote: Counting objects: 100% (5/5), done.
remote: Total 3 (delta 0), reused 0, pack-reused 0
Unpacking objects: 100% (3/3), done.
From https://github.com/your-username/student-portfolio
   a1b2c3d..b9c8d7e  main       -> origin/main
```

### (11) AFTER STATE
```
$ git log --oneline --all
b9c8d7e (origin/main) Update README (from web)
a1b2c3d (HEAD -> main) Add README with project info
```
`origin/main` **aage** badh gaya (b9c8d7e), par **local `main` abhi bhi a1b2c3d** par — working files unchanged. Merge karna abhi baaki (`git merge origin/main` ya `git pull`).

### (12) Internal Working
Git remote se naye objects download karke `.git/objects` mein rakhta hai aur `refs/remotes/origin/*` update karta hai. Aapki local branch pointer / working tree ko touch nahi karta.

### (13) Visual Flow
```
REMOTE main (b9c8d7e)
      │  git fetch (download only)
      ▼
LOCAL: origin/main → b9c8d7e   (updated)
       main        → a1b2c3d   (UNCHANGED)  ← merge abhi nahi hua
```

### (14) Variations
- `git fetch --all` → saare remotes.
- `git fetch --prune` → remote par delete ho chuki branches ke local-tracking refs bhi hatao.
- `git fetch origin main` → sirf ek branch.
- `git fetch --tags` → tags.

### (15) Real-World Use Case
Push se pehle developer `git fetch` karta hai, phir `git log main..origin/main` se dekhta hai kitne commits peeche hai, phir merge/rebase decide karta hai.

### (16) Common Mistakes
- `fetch` ke baad soch lena ki files update ho gayi (nahi — merge baaki).
- `fetch` aur `pull` ko same samajhna (pull = fetch + merge).

### (17) Troubleshooting
- Output `Everything up to date`-type / kuch naya nahi → remote par change nahi.
- Auth/URL errors → `remote -v` + credentials check.

### (18) Best Practices
- Working directory ke saath chhedchaad kiye bina update dekhne ka **safest** tareeka.
- `git fetch --prune` regularly (stale branches saaf).

### (19) Student Practice
- Easy: web par README edit karo, `git fetch` karo, `git log --all` mein difference dekho.
- Medium: `git log main..origin/main` se naye commits count karo.
- Challenging: fetch ke baad `git merge origin/main` karke local ko aage lao.

### (20) Interview Prep
- Q: `fetch` working files badalta hai? → A: Nahi.
- Q: `fetch` + `merge` = ? → A: `pull`.
- Scenario: remote changes dekhne hain bina apna kaam disturb kiye → `fetch`.

---

## 8. `git pull`

```
COMMAND:            git pull   |   git pull origin main
PURPOSE:            Remote ke naye commits download KARKE turant apni current branch mein merge karna.
WHY:                Local ko remote ke latest ke saath ek step mein sync karna.
```

### (1) Command Name
`git pull` / `git pull origin main`

### (2) Introduction
`git pull` = `git fetch` **+** `git merge origin/<branch>`. Yani download karo aur **turant mila (merge)** bhi do.

### (3) Why?
Team ke naye changes jaldi apne local mein chahiye hon to ek command.

### (4) Analogy
`fetch` = mailbox se parcel laana; `pull` = parcel laana **aur** turant khol ke saamaan ghar mein lagana (merge).

### (5) Syntax
```
git pull
git pull <remote> <branch>
```

### (6) Syntax Breakdown
- `git pull` → upstream set ho to kaafi.
- `<remote> <branch>` → explicit, e.g. `origin main`.

### (7) Prerequisites
- Remote set, internet.
- Local changes committed/stashed ho (uncommitted kaam conflict de sakta hai).

### (8) BEFORE STATE
```
$ git log --oneline
a1b2c3d (HEAD -> main, origin/main) Add README with project info
```
Remote par ek naya commit aa chuka hai (b9c8d7e) jo local ke paas nahi.

### (9) Exact Command
```
git pull origin main
```

### (10) EXPECTED OUTPUT (illustrative — fast-forward case)
```
remote: Enumerating objects: 5, done.
remote: Total 3 (delta 0), reused 0, pack-reused 0
Unpacking objects: 100% (3/3), done.
From https://github.com/your-username/student-portfolio
 * branch            main       -> FETCH_HEAD
   a1b2c3d..b9c8d7e  main       -> origin/main
Updating a1b2c3d..b9c8d7e
Fast-forward
 README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
```

### (11) AFTER STATE
```
$ git log --oneline
b9c8d7e (HEAD -> main, origin/main) Update README (from web)
a1b2c3d Add README with project info
```
Local `main` **aage** badh gaya, working files mein naya README aa gaya. Local = remote.

### (12) Internal Working
Do phases: (1) **fetch** — objects download + `origin/main` update; (2) **merge** — `origin/main` ko current branch mein milana. Agar seedhi line hai → **fast-forward** (bas pointer aage). Agar dono taraf alag commits → **merge commit** (ya conflict).

### (13) Visual Flow
```
REMOTE main (b9c8d7e)
      │  git pull  = fetch + merge
      ▼
LOCAL: origin/main → b9c8d7e
       main        → b9c8d7e   (UPDATED + files badle)
```

### (14) Variations
- `git pull --rebase` → merge ke bajaye **rebase** (history seedhi, no merge commit — Module 14).
- `git pull --ff-only` → sirf fast-forward; warna fail (safe, no surprise merge commit).
- `git pull --no-rebase` → force merge style.
- Config: `git config pull.rebase false|true` → default behaviour set.

### (15) Real-World Use Case
Din shuru karte hi `git pull` → teammates ke raat-bhar ke changes apne local mein, phir kaam shuru.

### (16) Common Mistakes
- Uncommitted changes ke upar `pull` → `error: Your local changes ... would be overwritten`. (Pehle commit/stash.)
- `pull` se **merge conflict** aaye to ghabra jaana (normal hai — Module 9 jaise resolve karo).
- `pull` ko `clone` samajhna (pull = update existing; clone = pehli baar).

### (17) Troubleshooting
- `Your local changes would be overwritten by merge` → `git stash` → `git pull` → `git stash pop` (Module 13).
- Conflict → files edit → `git add` → `git commit` (Module 9).
- `There is no tracking information` → `git pull origin main` explicit ya upstream set karo.

### (18) Best Practices
- Push se pehle hamesha `pull` (reject bachega).
- Team ke saath seedhi history ke liye `git pull --rebase` ya `pull.rebase true`.
- Pull se pehle apna kaam commit/stash karo.

### (19) Student Practice
- Easy: web par README badlo, `git pull` se local mein laao.
- Medium: ek local commit + remote par bhi ek alag commit → `pull` par kya hota hai (merge commit) dekho.
- Challenging: `git pull --rebase` vs normal `pull` ka history farak `--graph` se dikhao.

### (20) Interview Prep
- Q: `pull` kin do commands ka combo? → A: `fetch` + `merge`.
- Q: `pull` vs `fetch`? → A: fetch sirf download; pull download + merge.
- Q: `pull --rebase` kyun? → A: merge commit avoid, seedhi history.
- Scenario: push rejected → pehle `pull`, resolve, phir push.

---

## 9. Bade Differences — Side by Side (Zaroori)

### 9.1 `git fetch` vs `git pull`
| | `git fetch` | `git pull` |
|---|------------|-----------|
| Kya karta? | Sirf download | Download **+ merge** |
| Working files badalte? | **Nahi** | **Haan** |
| Current branch aage? | Nahi (sirf `origin/main`) | Haan |
| Safe? | Zyada safe (dekho phir decide) | Turant apply (surprise conflict ho sakta) |
| Formula | `fetch` | `fetch + merge` |

> **Ek line:** `pull = fetch + merge`. `fetch` dekhne ke liye, `pull` apply karne ke liye.

### 9.2 `git pull` vs `git clone`
| | `git pull` | `git clone` |
|---|-----------|------------|
| Kab? | Jab local repo **pehle se** hai | **Pehli baar**, local repo nahi |
| Kaam | Existing local ko update | Nayi local copy + full history download |
| Kitni baar? | Baar-baar (roz) | Ek baar (shuru mein) |
| origin set? | Pehle se | Clone khud set karta |

> **Ek line:** `clone` ek baar (shuru), `pull` har baar (update).

### 9.3 `git push` vs `git commit`
| | `git commit` | `git push` |
|---|-------------|-----------|
| Kahan save? | **Local** repo (.git) | **Remote** (GitHub) |
| Internet? | Nahi | Haan |
| Team ko dikhta? | Nahi | Haan |
| Order | Pehle | Baad mein (commit ke) |

> **Ek line:** `commit` local save, `push` remote upload. Push bina commit kuch nahi jaata.

### 9.4 Local vs Remote (recap diagram)
```
  LOCAL (laptop, git init)                    REMOTE (GitHub, "New repository")
  ────────────────────────                    ─────────────────────────────────
  Working Dir ─add→ Staging ─commit→ Local Repo ─push──────────► Remote Repo
                                            ▲                         │
                                            └────── pull (fetch+merge)┘
  clone: Remote ──────────────────────────────────► nayi Local (pehli baar)
```

---

## 10. Module 11 Practice Pack

> Answer key Section 11 mein. Pehle khud karo!

### A. MCQs (5)

**Q1.** `git fetch` aur `git pull` mein sahi antar?
- (a) Dono same hain
- (b) `fetch` download + merge; `pull` sirf download
- (c) `fetch` sirf download; `pull` = fetch + merge
- (d) `pull` sirf local par chalta hai

**Q2.** Existing local project ko pehli baar GitHub se jodne ki command?
- (a) `git clone origin`
- (b) `git remote add origin <url>`
- (c) `git push origin`
- (d) `git fetch origin`

**Q3.** `git push -u origin main` mein `-u` ka matlab?
- (a) force upload
- (b) undo last push
- (c) upstream set karo (branch link)
- (d) user authenticate karo

**Q4.** `git commit` ke baad bhi GitHub par changes dikhne ke liye kya zaroori?
- (a) kuch nahi, commit kaafi hai
- (b) `git push`
- (c) `git fetch`
- (d) `git status`

**Q5.** `git clone` kab use karte hain?
- (a) Har baar jab remote update karna ho
- (b) Pehli baar jab local copy hoti hi nahi
- (c) Local commit save karne ke liye
- (d) Branch banane ke liye

### B. Command Exercises (3)

**E1.** Local `student-portfolio` ko GitHub repo (SSH URL, `your-username`) se jodo, phir confirm karo connection bana. (do commands likho)

**E2.** `main` branch ko pehli baar GitHub par upload karo aur upstream link set karo. (ek command)

**E3.** Remote par aaye changes ko pehle **sirf dekhna** (download), phir alag step mein apni branch mein **milana** — do commands likho.

### C. Debugging (2)

**D1.** Push par error:
```
! [rejected]        main -> main (fetch first)
error: failed to push some refs to '...'
hint: Updates were rejected because the remote contains work that you do not have locally.
```
Kya hua? Step-by-step fix.

**D2.** Student:
```
$ git push
fatal: The current branch main has no upstream branch.
```
Kyun? Ek command se fix.

### D. Scenario (1)

**S1.** Aap aur aapka dost dono `student-portfolio` par kaam kar rahe ho. Subah aap kaam shuru karte ho. Dost ne raat ko 2 commits push kiye. Aapke paas 1 local uncommitted change hai. Safe tarike se (data khoye bina) latest sync karke apna kaam push karne ka **poora step-by-step** likho (commands + kyun).

### E. Assignment (1)

**A1.** Apni `student-portfolio` ke liye:
1. `git remote add origin <your-url>` + `git remote -v` verify.
2. `git push -u origin main` → GitHub par files dikhao (screenshot).
3. GitHub web par `README.md` mein ek line edit karke commit karo (remote par naya commit).
4. Local mein `git fetch` → `git log --all --oneline` mein `origin/main` aage dikhao.
5. `git pull` karke local ko sync karo; `git log` se confirm `HEAD`, `main`, `origin/main` ek jagah.
6. Ek chhoti nayi file add → commit → `git push` (ab bina `-u`). Verify.

---

## 11. ANSWER KEY — Module 11

### A. MCQs
- **Q1 → (c)** — fetch = download only; pull = fetch + merge.
- **Q2 → (b)** — `git remote add origin <url>` connection banata hai.
- **Q3 → (c)** — `-u` = `--set-upstream`, branch link.
- **Q4 → (b)** — commit local; GitHub ke liye `git push`.
- **Q5 → (b)** — clone pehli baar, jab local copy nahi.

### B. Exercises
**E1.**
```
git remote add origin git@github.com:your-username/student-portfolio.git
git remote -v
```
(Output do lines `origin ... (fetch)` / `(push)`.)

**E2.**
```
git push -u origin main
```

**E3.**
```
git fetch origin
git merge origin/main
```
(Yani `pull` ko do alag hisson mein todna.)

### C. Debugging
**D1.** Remote par aise commits hain jo local ke paas nahi (shayad web edit ya teammate). Push non-fast-forward reject. **Fix:**
```
git pull origin main          # (ya --rebase) remote changes laao + merge
# conflict aaye to resolve: edit → git add → git commit
git push                      # ab aage badh jayega
```

**D2.** `main` ka koi upstream set nahi (pehli baar push, ya `-u` bhoola). **Fix:**
```
git push -u origin main
```

### D. Scenario
**S1.**
1. Apna uncommitted kaam bachao:
   ```
   git stash            # kaam temporarily side (Module 13)
   ```
   (ya `git add` + `git commit` agar ready hai.)
2. Latest laao + merge:
   ```
   git pull origin main   # dost ke 2 commits aa gaye
   ```
3. Apna kaam wapas:
   ```
   git stash pop          # changes wapas; conflict ho to resolve
   ```
4. Commit + push:
   ```
   git add .
   git commit -m "My change"
   git push               # upstream set hai to kaafi
   ```
**Kyun:** stash se uncommitted kaam safe; pull se reject bacha; pop se kaam wapas; push se share.

### E. Assignment
Self-check:
- `git remote -v` → sahi URL, 2 lines.
- Push ke baad GitHub par README + HTML files dikhein.
- `fetch` ke baad `origin/main` local `main` se **aage**.
- `pull` ke baad teeno (`HEAD`, `main`, `origin/main`) **ek** commit par.
- Dusra push bina `-u` chala (upstream pehle set tha).

---

> **Level 3 complete!** Ab `student-portfolio` GitHub par live hai, aur aap push/pull/fetch/clone jaante ho.
> **Aage Level 4 — Advanced Git:** Module 12 (Undoing), 13 (Stashing), 14 (Rebase), 15 (Advanced Ops), 16 (Internals).
