# Module 4 — First Git Repository 🚀

> **Level 1 — Git Fundamentals** · Flagship Module
> Language: **Simple Hinglish**
> Project: **`student-portfolio`** (continuous demo)

Is module mein aap apni **pehli asli Git repository** banayenge aur apni **pehli commit** karenge. Yahaan tak aap Git install kar chuke (Module 3) aur `student-portfolio` folder bana chuke ho (Module 2). Ab hum usme Git ki jaan daalenge.

Hum 6 core commands ek-ek karke seekhenge — **har command poore 20-step framework se** — aur poore module mein **ek hi continuous demo** chalegi `student-portfolio` par:

```
git init  →  index.html banao  →  git status  →  git add  →  git commit  →  git log  →  git show
```

---

## 🎯 Is Module ke baad aap kya kar paaoge

- Samjhoge Git ke **teen areas** aur file ki **lifecycle** (Untracked → Modified → Staged → Committed)
- Ek folder ko Git repository banana (`git init`)
- Repo ki current haalat dekhna (`git status`)
- Changes ko stage karna (`git add`)
- Pehli snapshot save karna (`git commit`)
- History padhna (`git log`, `git log --oneline`)
- Kisi ek commit ko detail mein kholna (`git show`)

---

# 🧠 Part A — Git ka Mental Model (Padhna ZAROORI hai)

Commands ratne se pehle yeh samajhna bahut zaroori hai ki Git andar-andar kaam kaise karta hai. Agar yeh model clear ho gaya, toh aage sab commands "obvious" lagengi.

## A.1 — Git ke TEEN Areas

Jab aapke paas ek Git repository hoti hai, toh aapki files **teen jagah** reh sakti hain:

```
┌──────────────────────┐        ┌──────────────────────┐        ┌──────────────────────┐
│   WORKING DIRECTORY  │        │     STAGING AREA     │        │   LOCAL REPOSITORY   │
│   (Working Tree)     │        │       (Index)        │        │      (.git folder)   │
│                      │        │                      │        │                      │
│  Yahaan aap files    │ add →  │  Agli commit ke liye │ commit │  Permanently saved   │
│  likhte/edit karte   │ ─────► │  "ready" files ka    │ ─────► │  snapshots (history) │
│  ho. Real files.     │        │  waiting room        │        │  commits ki chain    │
└──────────────────────┘        └──────────────────────┘        └──────────────────────┘
        │                                                                   ▲
        │                         git checkout / git restore               │
        └───────────────────────────────────────────────────────────────  ┘
                           (repo se files wapas nikaalna)
```

| Area | Doosra naam | Yeh kya hai | Kahaan rehta hai |
|------|-------------|-------------|------------------|
| **Working Directory** | Working Tree | Jo files aap abhi dekh/edit kar rahe ho | Aapke folder mein normal files |
| **Staging Area** | Index | Agli commit mein kya-kya jaayega uski list | `.git/index` file |
| **Local Repository** | `.git` database | Saari committed history (snapshots) | `.git/` folder |

> 💡 **Yaad rakhne ka tarika:** Staging Area ek **"shopping cart"** hai. Aap dukaan (Working Directory) se saaman cart (Staging) mein daalte ho `git add` se. Phir bill (`git commit`) banate ho — cart ka saara saaman ek saath receipt (commit) ban jaata hai.

## A.2 — File ki LIFECYCLE (4 states)

Git ki nazar mein ek file in 4 mein se kisi ek state mein hoti hai:

```
   NEW FILE                    FILE EDIT KI                 git add                 git commit
   (Git ko nahi pata)          (Git ko pata tha)
        │                            │                          │                        │
        ▼                            ▼                          ▼                        ▼
 ┌─────────────┐  git add   ┌──────────────┐           ┌──────────────┐        ┌───────────────┐
 │  UNTRACKED  │ ─────────► │   MODIFIED   │ ────────► │    STAGED    │ ─────► │   COMMITTED   │
 │ (new file)  │            │ (tracked but │   git add │ (ready for   │ commit │ (safely saved │
 │             │            │   changed)   │           │   commit)    │        │  in history)  │
 └─────────────┘            └──────────────┘           └──────────────┘        └───────────────┘
        ▲                          ▲                                                    │
        └──────────────────────────┴────────────────────────────────────────────────  ┘
                      file dubara edit karo → wapas Modified ho jaati hai
```

| State | Matlab | Git tracking? |
|-------|--------|---------------|
| **Untracked** | Bilkul nayi file. Git ko iske baare mein kuch nahi pata. | ❌ Nahi |
| **Modified** | File track ho rahi thi, par aapne change kar di, abhi save (stage/commit) nahi hui | ✅ Haan |
| **Staged** | Change ko aapne `git add` se agli commit ke liye "ready" mark kar diya | ✅ Haan |
| **Committed** | Change safely `.git` repository mein save ho gayi | ✅ Haan |

> 🔑 **Golden point:** `git add` do kaam karti hai — Untracked file ko *track* karna shuru karti hai, AUR Modified/Untracked change ko Staging Area mein daalti hai. `git commit` Staging Area ka sab kuch ek snapshot bana deti hai.

Ab jab model clear hai, chalo ek-ek command 20-step framework se seekhte hain. 👇

---

# 🟢 Part B — Commands (20-Step Framework)

---

## COMMAND 1 — `git init`

### 1. Command Name
```bash
git init
```

### 2. Command Introduction
`git init` ek **normal folder ko Git repository bana deti hai**. Yeh folder ke andar ek chhupa hua (hidden) `.git` naam ka folder banati hai, jisme Git saari history aur settings rakhega. Is command ke baad hi Git us folder ko "track" karna shuru kar sakta hai.

### 3. Why Do We Need This?
Git kisi bhi random folder ko automatically track nahi karta. Pehle aapko use batana padta hai: *"Is folder ko apne control mein le lo."* Jab tak aap `git init` nahi chalaate, Git ke liye woh folder bas aam folder hai — na koi history, na commit, kuch nahi. `git init` woh "switch on" karne wala kaam hai.

### 4. Real-Life Analogy
Socho aapke paas ek **khaali diary** hai (aapka folder). `git init` us diary par likhna hai: *"Aaj se main har din ki entry record karunga."* Diary ke peeche ek chhupa index page ban jaata hai (`.git`) jahaan har entry ka record rahega. Diary wahi hai, par ab woh ek *journal* ban gayi.

### 5. Command Syntax
```bash
git init [directory-name]
```

### 6. Syntax Breakdown
| Part | Matlab |
|------|--------|
| `git` | Git program ko bulana |
| `init` | "initialize" — repository shuru karo |
| `[directory-name]` | *(optional)* Agar naam doge toh Git us naam ka naya folder bana kar usme repo banayega. Khaali chhodo toh **current folder** mein repo banta hai. |

### 7. Prerequisites
- Git installed hona chahiye (Module 3 mein kiya). Check: `git --version`
- Terminal us folder ke andar hona chahiye jise aap repo banana chahte ho
- *(Recommended)* Default branch ka naam `main` set ho: `git config --global init.defaultBranch main`

### 8. Before Executing
Hum Module 2 wale `student-portfolio` folder ke andar hain. Abhi yeh ek **normal khaali folder** hai — koi `.git` nahi.

```
student-portfolio/        ← normal folder, abhi Git repo NAHI hai
   (khaali)
```

Check karo ki abhi repo nahi hai:
```bash
cd student-portfolio
git status
```
Output (abhi repo nahi hai isliye error aayega — yeh normal hai):
```
fatal: not a git repository (or any of the parent directories): .git
```

### 9. Exact Terminal Command
```bash
git init
```

### 10. Expected Terminal Output
```
Initialized empty Git repository in /Users/you/student-portfolio/.git/
```
> Agar repo pehle se exist karti ho toh output thoda alag hota hai:
> `Reinitialized existing Git repository in /Users/you/student-portfolio/.git/`

### 11. After Executing
Folder ke andar ab ek hidden `.git/` folder ban gaya hai. Dekhne ke liye:
```bash
ls -a
```
```
.    ..    .git
```

```
student-portfolio/        ← ab yeh ek GIT REPOSITORY hai ✅
└── .git/                 ← hidden folder (Git ka dimaag)
    ├── HEAD
    ├── config
    ├── description
    ├── hooks/
    ├── info/
    ├── objects/          ← yahaan commits/snapshots store honge
    └── refs/             ← yahaan branches/tags ke pointers
```

### 12. Internal Working
Jab aap `git init` chalaate ho, Git chup-chaap yeh karta hai:
1. `.git/` folder banata hai.
2. Usme **`objects/`** (saara content yahaan store hota hai), **`refs/`** (branches/tags ke pointers) aur **`HEAD`** file banata hai.
3. **`HEAD`** file banti hai jo abhi `refs/heads/main` ki taraf ishaara karti hai — par woh branch abhi exist nahi karti (kyunki abhi koi commit nahi hui). Isliye ise **"unborn branch"** kehte hain.
4. Ek default **`config`** file banti hai repo-specific settings ke liye.

> ⚠️ `.git` folder ko haath mat lagao / delete mat karo — delete karoge toh poori history chali jaayegi aur folder wapas normal ban jaayega.

### 13. Visual Flow
```
Normal folder
     │
     │  git init
     ▼
.git/ folder ban gaya
     │
     ▼
Ab folder = Git Repository (tracking ke liye ready)
```

### 14. Command Variations
| Command | Kya karti hai |
|---------|---------------|
| `git init` | Current folder ko repo banati hai |
| `git init my-project` | `my-project` naam ka naya folder bana kar usme repo banati hai |
| `git init -b main` | Repo banate waqt hi default branch ka naam `main` set kar deti hai (Git 2.28+) |
| `git init --bare` | "Bare" repo — bina working directory ke (sirf servers/remotes ke liye, aam use mein nahi) |

### 15. Real-World Use Case
Jab bhi koi developer **naya project zero se** shuru karta hai (koi existing GitHub repo clone nahi kar raha), toh sabse pehla kadam hota hai folder banao aur `git init` chalao. Iske baad hi woh commits bana sakta hai aur baad mein GitHub par push kar sakta hai.

### 16. Common Mistakes
- ❌ Galat folder ke andar `git init` chala dena (jaise seedha `Desktop` ya home folder mein). Isse poora Desktop ek repo ban jaata hai — bada mess. Hamesha pehle `pwd` se jagah confirm karo.
- ❌ Ek repo ke **andar** doosra `git init` chala dena (nested repos) — confusion create karta hai.
- ❌ Socha ki `git init` khud files save kar degi — nahi, yeh sirf tracking "on" karti hai; save toh `git commit` se hota hai.

### 17. Troubleshooting
| Problem | Reason | Fix |
|---------|--------|-----|
| Galti se home/Desktop mein `git init` kar diya | Terminal galat jagah tha | Us folder mein jaao aur `rm -rf .git` (sirf `.git` delete hoga, aapki files safe) — **dhyaan se, sahi folder mein hi chalao** |
| `git: command not found` | Git installed nahi / PATH mein nahi | Module 3 dekho, Git dubara install karo |
| `.git` dikh nahi raha | Hidden folder hai | `ls -a` (Mac/Linux) ya Windows mein "Show hidden files" on karo |

### 18. Best Practices
- ✅ `git init` se pehle hamesha `pwd` chala kar jagah confirm karo.
- ✅ Ek project = ek repo. Nested repos avoid karo.
- ✅ Modern Git mein default branch `main` rakho (`git config --global init.defaultBranch main`).
- ✅ Init ke turant baad socho ki `.gitignore` chahiye ki nahi (Module 7 mein detail).

### 19. Student Practice
- 🟢 **Easy:** `test-repo` naam ka folder banao, usme jaao, `git init` chalao, phir `ls -a` se `.git` dekho.
- 🟡 **Medium:** `git init demo` se seedha folder-sameth repo banao. Verify karo ki `demo/.git` exist karta hai.
- 🔴 **Challenging:** Ek repo ke andar galti se `git init` dubara chalao. Output padho (`Reinitialized...`). Samjho ki isse purani history delete hoti hai ya nahi (jawab: nahi hoti).

### 20. Interview Preparation
**Q1. `git init` exactly kya banati hai?**
Current folder mein ek hidden `.git` folder, jisme `objects/`, `refs/`, aur `HEAD` hote hain — yeh Git ka poora database hai.

**Q2. `git init` aur `git clone` mein farak?**
`git init` khaali/naya repo zero se banata hai; `git clone` ek existing remote repo ki poori copy (history sameth) download karta hai.

**Q3. Kya `git init` dubara chalaane se data delete hota hai?**
Nahi. Woh safe hai — bas settings re-initialize karta hai, commits/history nahi chhedti.

**🎯 Scenario Q:** Aapne galti se `Documents` folder mein `git init` chala diya aur ab `git status` poore Documents ko track dikha raha hai. Kya karoge? → `Documents` folder mein jaa kar `rm -rf .git` (confirm `pwd` first), isse tracking hat jaayegi files safe rahengi.

### 📋 Output Format Block
```
COMMAND:            git init
PURPOSE:            Ek normal folder ko Git repository bana deta hai (.git folder banata hai)
WHY:                Git tak jab tak na bolo, woh folder track nahi karta. init woh "ON" switch hai.
SYNTAX:             git init [directory-name]
SYNTAX BREAKDOWN:   git=program, init=initialize, [dir]=optional naye folder ka naam
BEFORE STATE:       student-portfolio ek normal folder, koi .git nahi (git status → fatal: not a git repository)
PRACTICAL DEMO:     cd student-portfolio && git init
EXPECTED OUTPUT:    Initialized empty Git repository in /Users/you/student-portfolio/.git/
AFTER STATE:        .git/ hidden folder ban gaya; folder ab ek Git repo hai
INTERNAL WORKING:   objects/, refs/, HEAD banaye; HEAD → refs/heads/main (abhi unborn branch)
VARIATIONS:         git init my-project | git init -b main | git init --bare
REAL-WORLD USE CASE: Naya project zero se shuru karne ka pehla step
COMMON ERRORS:      Galat folder mein init, nested repos
BEST PRACTICES:     Pehle pwd check karo; ek project = ek repo; default branch main
PRACTICE:           test-repo banao → init → ls -a
INTERVIEW QUESTIONS: init vs clone; init dubara chalane ka asar
```

---

## COMMAND 2 — `git status`

### 1. Command Name
```bash
git status
```

### 2. Command Introduction
`git status` aapko batati hai ki **abhi repo ki haalat kya hai** — kaunsi files Untracked hain, kaunsi Modified, kaunsi Staged, aap kis branch par ho, aur abhi tak koi commit hui bhi hai ya nahi. Yeh Git ki sabse zyada use hone wali command hai.

### 3. Why Do We Need This?
Commit karne se pehle aapko pata hona chahiye ki *kya-kya change hua* aur *kya commit mein jaayega*. Bina `git status` dekhe commit karna aise hai jaise aankh band karke bill banana. Yeh command har kadam par "abhi main kahaan khada hoon" ka naksha deti hai.

### 4. Real-Life Analogy
Yeh aapki **"to-do list ki haalat"** jaisa hai: kaun se kaam abhi shuru bhi nahi hue (Untracked), kaun se chal rahe hain par save nahi (Modified), aur kaun se "done, ready to submit" (Staged). Ek nazar mein poori picture.

### 5. Command Syntax
```bash
git status [options]
```

### 6. Syntax Breakdown
| Part | Matlab |
|------|--------|
| `git` | Git program |
| `status` | "current state dikhao" |
| `[options]` | jaise `-s` (short/compact view), `-b` (branch info ke saath) |

### 7. Prerequisites
- Folder ek Git repo honi chahiye (`git init` ho chuki ho) — warna `fatal: not a git repository` aayega.

### 8. Before Executing
`git init` ho chuki hai. Ab hum apni pehli file banate hain — **`index.html`**. Yeh hamara portfolio ka home page hai.

File banao (Mac/Linux):
```bash
touch index.html
```
Phir editor mein yeh content daalo (`index.html`):
```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>My Portfolio</title>
</head>
<body>
  <h1>Priya Sharma</h1>
  <p>Web Developer (abhi seekh rahi hoon)</p>
  <p>Email: priya.sharma@example.com</p>
</body>
</html>
```

Ab folder aisa dikhta hai:
```
student-portfolio/
├── .git/            (hidden)
└── index.html       ← nayi file (Git ko abhi iske baare mein pata nahi = UNTRACKED)
```

### 9. Exact Terminal Command
```bash
git status
```

### 10. Expected Terminal Output
```
On branch main

No commits yet

Untracked files:
  (use "git add <file>..." to include in what will be committed)
	index.html

nothing added to commit but untracked files present (use "git add" to track)
```

### 11. After Executing
`git status` kuch change nahi karti — yeh **read-only** command hai. Yeh sirf batati hai:
- Aap `main` branch par ho
- Abhi tak koi commit nahi hui (`No commits yet`)
- `index.html` **Untracked** hai (red color mein dikhegi terminal mein)
- Git khud suggest kar raha hai: `use "git add ..."`

### 12. Internal Working
Git teen cheezein compare karta hai:
1. **HEAD commit** (last commit ka snapshot) — abhi koi commit nahi, isliye khaali.
2. **Staging Area (index)** — abhi khaali.
3. **Working Directory** — isme `index.html` hai.

Teeno ka difference dekh kar Git decide karta hai har file ka state. `index.html` kisi commit mein nahi hai, index mein bhi nahi — isliye **Untracked**.

### 13. Visual Flow
```
HEAD (last commit)  ──┐
Staging Area (index) ─┼──► git status inhe compare karta hai ──► result dikhata hai
Working Directory  ───┘
```

### 14. Command Variations
| Command | Kya karti hai | Output example |
|---------|---------------|----------------|
| `git status` | Full, detailed view | (upar wala) |
| `git status -s` | Short/compact view | `?? index.html` |
| `git status -s -b` | Short view + branch line | `## main` phir `?? index.html` |

Short view ke symbols: `??` = untracked, `A` = staged new, `M` = modified, `MM` = staged + phir aur modified.

### 15. Real-World Use Case
Professional developers `git status` **har commit se pehle aur baad mein** chalaate hain — yeh confirm karne ke liye ki galti se koi file chhoot toh nahi gayi, ya koi extra file toh stage nahi ho gayi. Yeh sabse zyada bar type ki jaane wali Git command hai.

### 16. Common Mistakes
- ❌ `git status` dekhe bina `git add .` kar dena, aur phir unwanted files (jaise `node_modules`, passwords wali file) commit ho jaana.
- ❌ Red (untracked/modified) aur green (staged) color ka farak na samajhna.
- ❌ `No commits yet` ko error samajh lena — yeh error nahi, bas naya repo hai.

### 17. Troubleshooting
| Problem | Reason | Fix |
|---------|--------|-----|
| `fatal: not a git repository` | Folder repo nahi hai / galat folder | Sahi folder mein jaao, ya `git init` chalao |
| File dikhni chahiye par nahi dikh rahi | `.gitignore` use use ignore kar raha hoga | `git status --ignored` ya Module 7 dekho |
| Sab kuch green dikh raha par samajh nahi aa raha | Woh staged files hain, commit ke liye ready | `git commit` karo |

### 18. Best Practices
- ✅ Har `git add` / `git commit` se pehle `git status` chalao.
- ✅ Terminal color on rakho — red (not staged) vs green (staged) turant samajh aata hai.
- ✅ Quick check ke liye `git status -s` useful hai.

### 19. Student Practice
- 🟢 **Easy:** Repo mein ek nayi file banao (`about.txt`) aur `git status` se use Untracked dekho.
- 🟡 **Medium:** `git status` aur `git status -s` dono chala kar output compare karo.
- 🔴 **Challenging:** Ek file banao, `git add` karo, phir **usi file ko dubara edit** karo. Ab `git status` chalao — dekho woh file "staged" AUR "not staged" dono mein kaise dikhti hai. Samjho kyun.

### 20. Interview Preparation
**Q1. `git status` red aur green files mein kya farak dikhati hai?**
Red = Working Directory ke changes jo abhi staged nahi (untracked ya modified); Green = Staging Area mein padi files jo agli commit mein jaayengi.

**Q2. Kya `git status` repo ko change karti hai?**
Nahi, yeh poori tarah read-only/safe hai — kabhi bhi bina dar ke chala sakte ho.

**Q3. `git status -s` ka `??` kya matlab?**
Woh file **untracked** hai — Git ko iske baare mein abhi pata nahi.

**🎯 Scenario Q:** Commit karne ja rahe ho par confirm karna hai ki sirf `index.html` jaaye, koi aur file galti se na jaaye. Kaise? → Pehle `git status` chalao; sirf `index.html` green (staged) dikhni chahiye, baaki files red/untracked rehni chahiye.

### 📋 Output Format Block
```
COMMAND:            git status
PURPOSE:            Repo ki current haalat dikhata hai (untracked/modified/staged + branch)
WHY:                Commit se pehle pata ho ki kya change hua aur kya commit hoga
SYNTAX:             git status [options]
SYNTAX BREAKDOWN:   git=program, status=state dikhao, -s=short, -b=branch
BEFORE STATE:       index.html bani hai par abhi Untracked hai
PRACTICAL DEMO:     git status
EXPECTED OUTPUT:    On branch main / No commits yet / Untracked files: index.html
AFTER STATE:        Kuch change nahi (read-only) — sirf info di
INTERNAL WORKING:   HEAD vs Staging vs Working Directory compare karke states batata hai
VARIATIONS:         git status -s | git status -s -b
REAL-WORLD USE CASE: Har commit se pehle/baad confirm karna; sabse zyada use hone wali command
COMMON ERRORS:      Bina status dekhe git add . karna; red/green confuse karna
BEST PRACTICES:     Har add/commit se pehle status; color on rakho
PRACTICE:           Nayi file banao → status mein Untracked dekho
INTERVIEW QUESTIONS: red vs green; status read-only hai; ?? ka matlab
```

---

## COMMAND 3 — `git add`

### 1. Command Name
```bash
git add index.html
```

### 2. Command Introduction
`git add` kisi file ke changes ko **Staging Area** mein daal deti hai — matlab aap Git ko bol rahe ho *"yeh change agli commit mein jaana chahiye."* Yeh Untracked file ko track bhi shuru karti hai.

### 3. Why Do We Need This?
Git har change ko apne aap commit nahi karta. Aapko choose karna padta hai ki **kaun se changes** is commit mein jaayenge. `git add` woh selection ka tareeka hai. Isi se aap related changes ek saath group kar paate ho aur clean, meaningful commits banate ho.

### 4. Real-Life Analogy
Dukaan mein ghoomte hue aap jo cheezein lena chahte ho unhe **shopping cart (trolley)** mein daalte ho. Cart = Staging Area. `git add` = cart mein daalna. Abhi payment nahi hua (commit nahi hua) — bas select kiya ki yeh cheezein bill mein jaayengi.

### 5. Command Syntax
```bash
git add <file-ya-pattern>
```

### 6. Syntax Breakdown
| Part | Matlab |
|------|--------|
| `git` | Git program |
| `add` | "staging area mein daalo" |
| `<file-ya-pattern>` | kaunsi file(s) — ek file ka naam, ya `.` (sab kuch), ya `*.html` (pattern) |

### 7. Prerequisites
- Repo honi chahiye (`git init` ho chuki)
- Kam se kam ek Untracked ya Modified file honi chahiye (warna add karne ko kuch nahi)

### 8. Before Executing
`git status` abhi `index.html` ko **Untracked** (red) dikha raha hai. Staging Area khaali hai.
```
Working Directory:  index.html  (Untracked)
Staging Area:       (khaali)
```

### 9. Exact Terminal Command
```bash
git add index.html
```

### 10. Expected Terminal Output
```
(koi output nahi)
```
> ⚠️ **Note:** `git add` success hone par **kuch print nahi karti** — "no news is good news". Yeh bilkul normal hai, ghabrao mat. Confirm karne ke liye `git status` chalao.

### 11. After Executing
Ab `index.html` **Staged** ho gayi. Confirm karo:
```bash
git status
```
```
On branch main

No commits yet

Changes to be committed:
  (use "git rm --cached <file>..." to unstage)
	new file:   index.html
```
`index.html` ab **green** mein dikhega aur `new file:` likha hoga.
```
Working Directory:  index.html
Staging Area:       index.html  (Staged ✅, commit ke liye ready)
```

### 12. Internal Working
Yeh thoda deep hai par bahut important:
1. Git `index.html` ka content leta hai aur usse ek **blob object** banata hai `.git/objects/` ke andar.
2. Content ka ek unique **SHA-1 hash** banta hai (ek lamba code jaise `abc1234...`) — yeh us content ki "fingerprint" hai.
3. Git **index file** (`.git/index`) ko update karta hai: ab usme likha hai *"index.html → us blob ka hash."*

Isliye `git add` sirf "naam note" nahi karti — woh us waqt ke content ka actual **snapshot** le leti hai. Isliye agar aap add ke **baad** file dubara edit karoge, toh naya change automatically staged nahi hoga — dubara `git add` karna padega.

### 13. Visual Flow
```
Working Directory
      │
      │  git add index.html
      ▼
Staging Area (Index)   ← index.html ab yahaan "ready" hai
      │
      │  (abhi commit baaki hai)
      ▼
Local Repository
```

### 14. Command Variations
| Command | Kya karti hai | Kab use |
|---------|---------------|---------|
| `git add index.html` | Sirf ek file stage | Jab precise control chahiye |
| `git add .` | Current folder + sub-folders ki saari changed/new files | Jaldi sab stage karna (dhyaan se!) |
| `git add -A` | Poore repo ki saari changes (new + modified + **deleted**) | Deletions bhi stage karni ho |
| `git add -u` | Sirf **already-tracked** files ki changes (new untracked skip) | Nayi files nahi chahiye |
| `git add -p` | File ke **parts (hunks)** interactively stage | Ek file mein se kuch hi changes commit karne ho |

> ⚠️ `git add .` convenient hai par khatarnaak bhi — yeh galti se unwanted files (passwords, build junk) bhi stage kar sakti hai. Isliye pehle `git status` zaroor dekho, ya `.gitignore` use karo (Module 7).

### 15. Real-World Use Case
Maan lo aapne ek feature pe kaam karte waqt 5 files chhedi, par abhi sirf 2 "login" se related files commit karni hain (taaki commit focused rahe). Toh:
```bash
git add login.js login.css
```
Baaki 3 files ko abhi chhod do — woh agli commit mein jaayengi. Yahi "clean, atomic commits" ka raaz hai.

### 16. Common Mistakes
- ❌ `git add` ke baad file dubara edit karna aur yeh soch lena ki naya change bhi automatically staged hai — nahi, dubara `git add` karna padta hai.
- ❌ Soch-samjhe bina `git add .` chala dena aur secrets/junk commit kar dena.
- ❌ `git add` ke silent (no output) ko error samajhna.

### 17. Troubleshooting
| Problem | Reason | Fix |
|---------|--------|-----|
| `fatal: pathspec 'index.html' did not match any files` | File ka naam galat hai ya file us folder mein hai hi nahi | `ls` se naam/spelling check karo (case-sensitive!) |
| Add kiya par `git status` abhi bhi red dikha raha | File add ke baad dubara edit ho gayi | `git add index.html` dubara chalao |
| Galti se galat file add kar di | Unstage karni hai | `git restore --staged <file>` (ya naye repo mein `git rm --cached <file>`) |

### 18. Best Practices
- ✅ Specific file naam se add karo (`git add index.html`) jab tak aapko pakka na ho ki sab kuch chahiye.
- ✅ `git add .` se pehle hamesha `git status` dekho.
- ✅ Related changes ko ek saath stage karo taaki commit ka ek saaf matlab ho.
- ✅ Secrets/junk ke liye `.gitignore` banao (Module 7).

### 19. Student Practice
- 🟢 **Easy:** `index.html` ko `git add` karo, phir `git status` se use green/staged confirm karo.
- 🟡 **Medium:** Do nayi files banao, dono ko `git add .` se ek saath stage karo, status dekho.
- 🔴 **Challenging:** `index.html` stage karo, phir use edit karo. `git status` chalao — dekho ek hi file "Changes to be committed" aur "Changes not staged" dono mein. Samjhao kyun aur fix karo (dubara `git add`).

### 20. Interview Preparation
**Q1. `git add` exactly kya karti hai?**
File ke current content ka snapshot (blob) banati hai aur use Staging Area (index) mein register karti hai — agli commit ke liye ready mark karti hai.

**Q2. `git add .` aur `git add -A` mein farak?**
`git add .` current directory (aur neeche) ki changes stage karti hai; `git add -A` poore repo ki saari changes — including deletions — stage karti hai, chahe aap kisi bhi sub-folder mein ho.

**Q3. Add ke baad file edit karun toh naya change commit hoga?**
Nahi — jo aapne add kiya tha wahi snapshot commit hoga. Naya change bhi chahiye toh dubara `git add` karo.

**🎯 Scenario Q:** Aapne galti se ek password file `git add` kar di jo abhi commit nahi hui. Unstage kaise karoge? → `git restore --staged secrets.txt` (file working directory mein safe rehti hai, bas staging se hat jaati hai).

### 📋 Output Format Block
```
COMMAND:            git add index.html
PURPOSE:            File ke changes ko Staging Area mein daalta hai (agli commit ke liye ready)
WHY:                Git khud decide nahi karta kya commit ho — aap add se choose karte ho
SYNTAX:             git add <file-ya-pattern>
SYNTAX BREAKDOWN:   git=program, add=stage karo, <file>=ek file/. /pattern
BEFORE STATE:       index.html Untracked (red); Staging khaali
PRACTICAL DEMO:     git add index.html
EXPECTED OUTPUT:    (koi output nahi — silent success)
AFTER STATE:        index.html Staged (green, "new file:"); git status se confirm
INTERNAL WORKING:   content ka blob object + SHA-1 hash banaya; index file update ki
VARIATIONS:         git add . | git add -A | git add -u | git add -p
REAL-WORLD USE CASE: Related files hi stage karke clean/atomic commit banana
COMMON ERRORS:      add ke baad edit (dubara add nahi karna); soch-samjhe bina git add .
BEST PRACTICES:     Specific file se add; git add . se pehle status; secrets .gitignore mein
PRACTICE:           index.html add karke status mein green dekho
INTERVIEW QUESTIONS: add . vs -A; add ke baad edit; unstage kaise
```

---

## COMMAND 4 — `git commit`

### 1. Command Name
```bash
git commit -m "Add initial portfolio page"
```

### 2. Command Introduction
`git commit` Staging Area ki saari files ka ek **permanent snapshot** bana kar repository (`.git`) mein save kar deti hai. Yeh snapshot history mein hamesha ke liye darj ho jaata hai aur ise ek unique ID (hash) milta hai. `-m` ke saath aap ek message dete ho jo batata hai ki is commit mein kya kiya.

### 3. Why Do We Need This?
Staging Area temporary hai — asli "save point" commit hota hai. Commit ke baad hi aapka kaam safe hota hai, history mein aata hai, aur aap future mein us point par wapas aa sakte ho. Bina commit, Git ke liye aapka kaam "pending" hi rehta hai.

### 4. Real-Life Analogy
Video game ka **"SAVE POINT"**. Aap us point par wapas aa sakte ho chahe aage kuch bhi ho jaaye. Ya phone ka photo "capture" button — jo cart (staging) mein tha uski ek permanent photo (snapshot) ban gayi, receipt/label (commit message) ke saath.

### 5. Command Syntax
```bash
git commit -m "<message>"
```

### 6. Syntax Breakdown
| Part | Matlab |
|------|--------|
| `git` | Git program |
| `commit` | "staging ka snapshot save karo" |
| `-m` | "message" — commit ka message isi line mein de raha hoon |
| `"<message>"` | Chhota saaf description ki is commit mein kya hua |

### 7. Prerequisites
- Staging Area mein kam se kam ek change hona chahiye (warna "nothing to commit")
- Git identity set honi chahiye (Module 3 — `user.name` aur `user.email`), warna Git naam/email maangega

### 8. Before Executing
`index.html` **staged** hai. Pehli commit karne ja rahe hain (ise **root commit** kehte hain kyunki yeh repo ki bilkul pehli commit hai).
```
Staging Area:       index.html  (Staged, ready)
Local Repository:   (abhi khaali — No commits yet)
```

### 9. Exact Terminal Command
```bash
git commit -m "Add initial portfolio page"
```

### 10. Expected Terminal Output
```
[main (root-commit) a1b2c3d] Add initial portfolio page
 1 file changed, 12 insertions(+)
 create mode 100644 index.html
```
> `a1b2c3d` — **illustrative short hash** (aapke paas alag aayega — har commit ka hash unique hota hai).
> `(root-commit)` sirf pehli commit par aata hai. `12 insertions(+)` = humne `index.html` mein 12 lines add kiye.

### 11. After Executing
- Ab repo mein **1 commit** hai.
- `index.html` ab **Committed** state mein hai — safely `.git` mein saved.
- Staging Area **khaali** ho gaya (uska content commit mein chala gaya).
- `main` branch ab asli mein "exist" karti hai (yeh commit uska pehla point hai).

```bash
git status
```
```
On branch main
nothing to commit, working tree clean
```
`"working tree clean"` = sab kuch saved hai, kuch pending nahi. 🎉

### 12. Internal Working
Commit ke peeche Git chaar cheezein karta hai:
1. **Tree object** banata hai — jo Staging Area ka poora folder structure capture karta hai (kaun si file, kaunsa blob).
2. **Commit object** banata hai jisme hota hai: us tree ka pointer, aapka naam/email (author), date/time, commit message, aur **parent commit ka hash** (pehli commit ka koi parent nahi — isliye "root-commit").
3. Commit object ka ek unique **SHA hash** banta hai (`a1b2c3d...`).
4. **`main` branch** ko update karta hai taaki woh is naye commit ki taraf ishaara kare. Aur **`HEAD`** → `main` → yeh commit.

```
HEAD ──► main ──► [commit a1b2c3d] ──► tree ──► blob (index.html content)
```

### 13. Visual Flow
```
Staging Area (index.html)
       │
       │  git commit -m "..."
       ▼
Local Repository
   [ commit a1b2c3d ]  ← HEAD -> main yahaan point karta hai
   Staging ab khaali, working tree clean
```

### 14. Command Variations
| Command | Kya karti hai | Dhyaan |
|---------|---------------|--------|
| `git commit -m "msg"` | Message ke saath commit | Sabse common |
| `git commit` | Editor khulta hai (vim/nano) message likhne ke liye | `-m` na do toh |
| `git commit -am "msg"` | **Tracked** files ko auto-stage + commit, ek step mein | Untracked (nayi) files par kaam **nahi** karta |
| `git commit --amend` | Pichli commit ko badalna (message ya files) | History badalta hai — **shared/pushed commit par avoid** |

> `-am` shortcut hamari pehli commit par kaam nahi karega kyunki `index.html` abhi untracked thi; woh sirf already-tracked files auto-stage karta hai.

### 15. Real-World Use Case
Developers din mein kayi chhoti-chhoti, focused commits karte hain — har commit ek logical kaam. Jaise: `"Add login form"`, `"Fix header alignment"`, `"Update README with setup steps"`. Achhe commit messages se poori team (aur future ka aap) ko history padhna aasaan hota hai.

### 16. Common Mistakes
- ❌ Bekaar/vague message dena: `"update"`, `"asdf"`, `"final"`, `"final2"` — baad mein kuch samajh nahi aata.
- ❌ `-m` bhool jaana aur achanak vim editor khul jaana (ghabra kar terminal band kar dena). Vim se nikalne ke liye: `Esc` phir `:wq` phir `Enter`.
- ❌ Staging bina commit karna aur `nothing to commit` dekh kar confuse hona.
- ❌ Bahut saari unrelated changes ek hi giant commit mein ghusa dena.

### 17. Troubleshooting
| Problem | Reason | Fix |
|---------|--------|-----|
| `nothing to commit, working tree clean` | Staging khaali hai | Pehle `git add <file>` karo |
| `Please tell me who you are` / `empty ident name` | Identity set nahi | `git config --global user.name "..."` aur `user.email "..."` (Module 3) |
| Vim khul gaya galti se | `-m` nahi diya | `Esc` → `:q!` → `Enter` (bina save nikle), phir `-m` ke saath dubara |
| Message mein typo reh gaya (abhi tak push nahi ki) | — | `git commit --amend -m "sahi message"` |

### 18. Best Practices
- ✅ Message imperative mood mein likho: **"Add login page"** (not "added", not "adding").
- ✅ Chhoti, focused, "atomic" commits banao — ek commit = ek logical change.
- ✅ Message ki pehli line 50 characters ke aas-paas rakho; zaroorat ho toh neeche khaali line ke baad detail.
- ✅ Commit se pehle `git status` / `git diff --staged` se confirm karo ki sahi cheez ja rahi.

### 19. Student Practice
- 🟢 **Easy:** `index.html` stage karke `git commit -m "Add initial portfolio page"` karo. Output padho, short hash note karo.
- 🟡 **Medium:** `about.html` naam ki nayi file banao, stage karo, `git commit -m "Add about page"` karo. Ab repo mein 2 commits hain.
- 🔴 **Challenging:** Bina `-m` ke sirf `git commit` chalao, editor mein message likho, save karke bahar niklo (vim: `Esc :wq`). Confirm commit ban gayi.

### 20. Interview Preparation
**Q1. Commit mein kya-kya store hota hai?**
Ek tree (snapshot of staged files), parent commit ka pointer, author/committer naam-email, timestamp, commit message, aur ek unique SHA hash.

**Q2. `git add` aur `git commit` alag kyun hain (ek hi step kyun nahi)?**
Taaki aap choose kar sako ki *kaun se* changes ek commit mein jaayenge — isse clean, meaningful, atomic commits bante hain.

**Q3. Commit ka hash kaise banta hai aur har commit ka alag kyun?**
SHA content, metadata (author, time, message) aur parent hash se bana hota hai — thoda sa bhi farak alag hash deta hai, isliye har commit unique hoti hai.

**🎯 Scenario Q:** Aapne abhi commit ki par message mein typo tha (aur abhi push nahi ki). Kaise theek karoge? → `git commit --amend -m "Sahi message"` (dhyaan: yeh tab tak safe hai jab tak commit share/push nahi hui).

### 📋 Output Format Block
```
COMMAND:            git commit -m "Add initial portfolio page"
PURPOSE:            Staging Area ka permanent snapshot repo mein save karta hai (history mein)
WHY:                Staging temporary hai; commit asli "save point" hai — yahan kaam safe hota hai
SYNTAX:             git commit -m "<message>"
SYNTAX BREAKDOWN:   git=program, commit=snapshot save, -m=message inline, "..."=description
BEFORE STATE:       index.html Staged; repo mein No commits yet
PRACTICAL DEMO:     git commit -m "Add initial portfolio page"
EXPECTED OUTPUT:    [main (root-commit) a1b2c3d] Add initial portfolio page / 1 file changed, 12 insertions(+) / create mode 100644 index.html   (a1b2c3d illustrative)
AFTER STATE:        1 commit ban gayi; staging khaali; git status → working tree clean
INTERNAL WORKING:   tree + commit object banaye; SHA hash; main branch + HEAD naye commit par
VARIATIONS:         git commit (editor) | git commit -am | git commit --amend
REAL-WORLD USE CASE: Chhoti focused commits, saaf messages se team history padh sake
COMMON ERRORS:      vague message; -m bhoolna (vim); bina stage commit
BEST PRACTICES:     imperative message; atomic commits; commit se pehle status/diff --staged
PRACTICE:           index.html commit karo; phir about.html commit karo (2 commits)
INTERVIEW QUESTIONS: commit mein kya store; add vs commit; amend typo fix
```

---

## COMMAND 5 — `git log`

### 1. Command Name
```bash
git log
```

### 2. Command Introduction
`git log` aapke repo ki **commit history** dikhati hai — sabse nayi commit sabse upar. Har commit ka hash, author, date, aur message dikhta hai. Yeh aapki project ki "time machine ka index" hai.

### 3. Why Do We Need This?
Kuch commits ke baad aapko yaad rakhna mushkil ho jaata hai ki kab kya kiya. `git log` poori history ek jagah deti hai — kisne, kab, kya change kiya. Debugging, review, aur kisi purane point par wapas jaane ke liye yeh zaroori hai.

### 4. Real-Life Analogy
Bank passbook ya WhatsApp chat history jaisa — har entry timestamp aur detail ke saath, latest sabse upar/neeche. Aap scroll karke dekh sakte ho "kab kya hua".

### 5. Command Syntax
```bash
git log [options]
```

### 6. Syntax Breakdown
| Part | Matlab |
|------|--------|
| `git` | Git program |
| `log` | "commit history dikhao" |
| `[options]` | jaise `--oneline`, `--graph`, `--stat`, `-n 5` |

### 7. Prerequisites
- Kam se kam **ek commit** honi chahiye — warna `fatal: your current branch 'main' does not have any commits yet`.

### 8. Before Executing
Humne abhi `"Add initial portfolio page"` commit kar li hai. Repo mein ab 1 commit hai.
```
Local Repository: [ a1b2c3d  "Add initial portfolio page" ]  ← HEAD -> main
```

### 9. Exact Terminal Command
```bash
git log
```

### 10. Expected Terminal Output
```
commit a1b2c3d4e5f6a7b8c9d0e1f2a3b4c5d6e7f8a9b0 (HEAD -> main)
Author: Priya Sharma <priya.sharma@example.com>
Date:   Mon Dec 29 10:15:42 2026 +0530

    Add initial portfolio page
```
> Hash `a1b2c3d4...` **illustrative** hai. Agar history lambi ho toh Git ek **pager** (jaise `less`) mein kholta hai — bahar nikalne ke liye `q` dabao.

Aur chhoti-compact history ke liye:
```bash
git log --oneline
```
```
a1b2c3d (HEAD -> main) Add initial portfolio page
```

### 11. After Executing
Kuch change nahi hota — `git log` bhi **read-only** hai. Bas history screen par dikhti hai. `(HEAD -> main)` batata hai ki abhi aap kis commit par aur kis branch par ho.

### 12. Internal Working
Git `HEAD` se shuru karta hai (abhi woh latest commit par hai), us commit ko dikhata hai, phir uske **parent** par jaata hai, phir uske parent par... aur aise peeche-peeche chalte hue poori chain dikhata hai. Isiliye order newest → oldest hota hai. (Hamare paas abhi 1 hi commit hai jiska koi parent nahi.)

### 13. Visual Flow
```
HEAD -> main
   │
   ▼
[ a1b2c3d ] ──(parent)──► (koi nahi — root commit)
   newest
```
Jab aur commits aayengi:
```
[c3] ──► [c2] ──► [c1 root]
 ↑
HEAD -> main  (log inhi ko newest→oldest dikhata hai)
```

### 14. Command Variations
| Command | Kya dikhati hai |
|---------|-----------------|
| `git log` | Full detail (hash, author, date, message) |
| `git log --oneline` | Har commit ek line mein (short hash + message) — quick overview |
| `git log --oneline --graph --all` | ASCII graph ke saath saari branches — branching samajhne mein best |
| `git log --stat` | Har commit mein kaunsi files, kitni lines change hui |
| `git log -n 3` | Sirf last 3 commits |
| `git log -p` | Har commit ka poora diff (actual code changes) |
| `git log --oneline --author="Priya"` | Sirf us author ki commits |

### 15. Real-World Use Case
Jab koi bug aata hai, developer `git log --oneline` se recent commits scan karta hai taaki pata lage kaunsi commit ne shayad bug introduce kiya. Team projects mein `git log --graph --oneline --all` se poori branching picture milti hai.

### 16. Common Mistakes
- ❌ Log khulne par screen "atak" gayi lagti hai — woh pager (`less`) hai; `q` se nikalo (ghabra kar terminal band mat karo).
- ❌ `git log` bina commit ke chalana aur error se confuse hona.
- ❌ Lambi history mein sirf default view dekhna — `--oneline` zyada useful hota hai.

### 17. Troubleshooting
| Problem | Reason | Fix |
|---------|--------|-----|
| `does not have any commits yet` | Abhi koi commit nahi | Pehle `git add` + `git commit` karo |
| Screen atak gayi / command return nahi ho rahi | Pager khula hai | `q` dabao |
| Bahut lambi history | — | `git log --oneline -n 10` se short rakho |

### 18. Best Practices
- ✅ Rozmarra ke liye `git log --oneline` sabse handy hai.
- ✅ Branches samajhne ke liye `git log --oneline --graph --all`.
- ✅ Ek alias bana lo: `git config --global alias.lg "log --oneline --graph --all"` — phir `git lg`.

### 19. Student Practice
- 🟢 **Easy:** `git log` chala kar apni pehli commit ka pura hash, author, date dekho. `q` se bahar niklo.
- 🟡 **Medium:** Ek aur file commit karo, phir `git log --oneline` se dono commits ek-ek line mein dekho.
- 🔴 **Challenging:** `git log --stat` chala kar dekho har commit mein kitni files/lines change hui. `git log -n 1` se sirf latest commit dikhao.

### 20. Interview Preparation
**Q1. `git log` commits kis order mein dikhata hai aur kyun?**
Newest → oldest, kyunki Git HEAD se shuru karke parent-by-parent peeche chalta hai.

**Q2. `git log` aur `git log --oneline` mein farak?**
`git log` har commit ka full detail (hash, author, date, message) deta hai; `--oneline` har commit ko ek line (short hash + message) mein — quick overview ke liye.

**Q3. Log pager se kaise niklte ho?**
`q` key dabakar.

**🎯 Scenario Q:** 50 commits ki history mein aapko woh commit dhoondni hai jahaan "login" word message mein ho. Kaise? → `git log --oneline --grep="login"`.

### 📋 Output Format Block
```
COMMAND:            git log
PURPOSE:            Commit history dikhata hai (newest upar) — hash, author, date, message
WHY:                Yaad rakhna ki kab kya hua; debugging/review/wapas jaane ke liye
SYNTAX:             git log [options]
SYNTAX BREAKDOWN:   git=program, log=history, [options]=--oneline/--graph/--stat/-n
BEFORE STATE:       Repo mein 1 commit (a1b2c3d "Add initial portfolio page")
PRACTICAL DEMO:     git log   (aur git log --oneline)
EXPECTED OUTPUT:    commit a1b2c3d... (HEAD -> main) / Author / Date / Add initial portfolio page
AFTER STATE:        Kuch change nahi (read-only); history screen par dikhi
INTERNAL WORKING:   HEAD se shuru, parent-by-parent peeche chalta hai (newest→oldest)
VARIATIONS:         --oneline | --graph --all | --stat | -n 3 | -p | --grep
REAL-WORLD USE CASE: Bug dhoondhne ke liye recent commits scan; team branching picture
COMMON ERRORS:      pager (less) mein atakna (q se niklo); bina commit chalana
BEST PRACTICES:     rozmarra --oneline; branches ke liye --graph --all; alias lg
PRACTICE:           git log padho (q se niklo); --oneline se 2 commits dekho
INTERVIEW QUESTIONS: order kyun newest-first; log vs --oneline; pager se niklna
```

---

## COMMAND 6 — `git show`

### 1. Command Name
```bash
git show
```

### 2. Command Introduction
`git show` kisi **ek commit ko detail mein kholti** hai — uska metadata (hash, author, date, message) PLUS us commit mein **exactly kya code change hua** (diff). Bina kisi argument ke yeh **latest commit (HEAD)** dikhati hai.

### 3. Why Do We Need This?
`git log` sirf batati hai ki kaunsi commits hui. Par "us commit mein asli mein kya badla?" — yeh `git show` batati hai. Jab aapko ek specific commit ka content/diff dekhna ho, review karna ho, ya samajhna ho ki usme kya hua, tab yeh use hoti hai.

### 4. Real-Life Analogy
`git log` = ek saal ka **calendar** jahaan har din ek entry hai. `git show` = kisi ek din ki entry par click karke **poori detail** padhna — us din exactly kya likha/kiya gaya.

### 5. Command Syntax
```bash
git show [commit-hash]
```

### 6. Syntax Breakdown
| Part | Matlab |
|------|--------|
| `git` | Git program |
| `show` | "is commit ki poori detail + diff dikhao" |
| `[commit-hash]` | *(optional)* kaunsi commit — na do toh latest (HEAD). Short hash bhi chalega (`a1b2c3d`) |

### 7. Prerequisites
- Kam se kam ek commit honi chahiye.
- Agar specific hash de rahe ho toh woh hash valid hona chahiye (`git log --oneline` se le sakte ho).

### 8. Before Executing
Humari ek commit hai (`a1b2c3d` — "Add initial portfolio page"). Hum dekhna chahte hain ki is commit mein exactly kya add hua.
```
Local Repository: [ a1b2c3d  "Add initial portfolio page" ]  ← HEAD
```

### 9. Exact Terminal Command
```bash
git show
```
*(ya specific:)* `git show a1b2c3d`

### 10. Expected Terminal Output
```
commit a1b2c3d4e5f6a7b8c9d0e1f2a3b4c5d6e7f8a9b0 (HEAD -> main)
Author: Priya Sharma <priya.sharma@example.com>
Date:   Mon Dec 29 10:15:42 2026 +0530

    Add initial portfolio page

diff --git a/index.html b/index.html
new file mode 100644
index 0000000..3b1f8c2
--- /dev/null
+++ b/index.html
@@ -0,0 +1,12 @@
+<!DOCTYPE html>
+<html lang="en">
+<head>
+  <meta charset="UTF-8">
+  <title>My Portfolio</title>
+</head>
+<body>
+  <h1>Priya Sharma</h1>
+  <p>Web Developer (abhi seekh rahi hoon)</p>
+  <p>Email: priya.sharma@example.com</p>
+</body>
+</html>
```
> Hashes **illustrative** hain. Har `+` line ka matlab **add hui line** (nayi file isliye sab add). Agar lines delete hoti toh `-` ke saath (red) dikhtin. `--- /dev/null` batata hai ki pehle yeh file थी hi nahi (new file).

### 11. After Executing
Kuch change nahi — `git show` bhi **read-only** hai. Bas us commit ka pura detail + diff screen par aaya. (Lambi output ho toh `git log` ki tarah pager khul sakta hai — `q` se niklo.)

### 12. Internal Working
Git us commit object ko padhta hai → uska metadata (author, date, message) dikhata hai → us commit ke tree ko uske **parent** ke tree se compare karta hai → jo farak nikla usko **diff** ki tarah dikhata hai. Hamari pehli commit ka koi parent nahi, isliye Git use "khaali" (`/dev/null`) se compare karta hai — matlab saari lines "nayi added" dikhti hain.

### 13. Visual Flow
```
git show a1b2c3d
      │
      ├─► commit metadata (author, date, message)
      └─► diff = (is commit ka tree)  minus  (parent ka tree)
               pehli commit → parent khaali → saari lines +added
```

### 14. Command Variations
| Command | Kya dikhati hai |
|---------|-----------------|
| `git show` | Latest (HEAD) commit + diff |
| `git show a1b2c3d` | Us specific commit ka detail + diff |
| `git show HEAD~1` | HEAD se ek commit peeche wali |
| `git show --stat` | Diff ki jagah sirf file-wise summary (kitni files/lines) |
| `git show a1b2c3d:index.html` | Us commit ke waqt `index.html` ka **poora content** (diff nahi) |

### 15. Real-World Use Case
Code review ya debugging mein developer `git log --oneline` se commit dhoondta hai, phir `git show <hash>` se dekhta hai ki us exact commit mein kya-kya badla — bina poori file khole. Shak ho ki fulaani commit ne bug daala, toh `git show` turant confirm kar deti hai.

### 16. Common Mistakes
- ❌ `git show` ko `git log` samajhna — `show` ek hi commit ka diff deta hai, `log` list deta hai.
- ❌ Galat/adhoora hash dena (`git show xyz` jo exist nahi karta).
- ❌ Lambi diff output par pager mein atak jaana — `q` se niklo.

### 17. Troubleshooting
| Problem | Reason | Fix |
|---------|--------|-----|
| `fatal: bad revision 'xyz'` | Hash galat/exist nahi | `git log --oneline` se sahi hash copy karo |
| `fatal: your current branch ... does not have any commits yet` | Koi commit hi nahi | Pehle commit karo |
| Screen atak gayi | Pager khula | `q` dabao |

### 18. Best Practices
- ✅ `git log --oneline` se hash lo, phir `git show <hash>`.
- ✅ Sirf summary chahiye toh `git show --stat` — fast.
- ✅ Diff padhte waqt `+` (added) aur `-` (removed) lines par dhyaan do.

### 19. Student Practice
- 🟢 **Easy:** `git show` chala kar apni pehli commit ka diff dekho — saari `+` lines dhoondo.
- 🟡 **Medium:** `git log --oneline` se hash copy karo aur `git show <hash>` chalao. `git show --stat` se compare karo.
- 🔴 **Challenging:** Ek aur commit karo (file edit karke). Phir `git show HEAD` (nayi) aur `git show HEAD~1` (purani) compare karo — dekho diff kaise alag hai.

### 20. Interview Preparation
**Q1. `git show` aur `git log` mein farak?**
`git log` = commits ki list; `git show` = ek commit ka pura detail + actual diff (kya code change hua).

**Q2. Argument ke bina `git show` kaunsi commit dikhati hai?**
HEAD — yaani latest/current commit.

**Q3. First commit ke diff mein saari lines `+` (added) kyun dikhti hain?**
Kyunki uska koi parent nahi; Git use khaali (`/dev/null`) se compare karta hai — isliye sab lines nayi "added" lagti hain.

**🎯 Scenario Q:** Aapko dekhna hai ki kisi purani commit ke waqt `index.html` ka pura content kya tha (diff nahi, full file). Kaise? → `git show <hash>:index.html`.

### 📋 Output Format Block
```
COMMAND:            git show
PURPOSE:            Ek commit ka pura detail (metadata) + diff (kya code change hua) dikhata hai
WHY:                log sirf list deta hai; show batata hai us commit mein ASLI mein kya badla
SYNTAX:             git show [commit-hash]
SYNTAX BREAKDOWN:   git=program, show=detail+diff, [hash]=kaunsi commit (na do toh HEAD)
BEFORE STATE:       1 commit (a1b2c3d); dekhna hai usme kya add hua
PRACTICAL DEMO:     git show   (ya git show a1b2c3d)
EXPECTED OUTPUT:    commit a1b2c3d... + Author/Date/message + diff (index.html, saari + lines)
AFTER STATE:        Kuch change nahi (read-only); detail+diff screen par
INTERNAL WORKING:   commit ka tree vs parent ka tree compare = diff; first commit → parent khaali
VARIATIONS:         git show <hash> | HEAD~1 | --stat | <hash>:index.html
REAL-WORLD USE CASE: Review/debug — kis commit ne kya badla turant dekhna
COMMON ERRORS:      show ko log samajhna; galat hash; pager mein atakna (q)
BEST PRACTICES:     log --oneline se hash lo; summary ke liye --stat; +/- lines padho
PRACTICE:           git show se pehli commit ka diff; HEAD vs HEAD~1 compare
INTERVIEW QUESTIONS: show vs log; bina arg HEAD; first commit saari + kyun
```

---

# 🔁 Part C — Poori Continuous Demo (Ek Nazar Mein)

Yeh raha `student-portfolio` par shuru-se-aakhir tak ka poora flow, ek saath:

```bash
# 1. Folder ke andar jaao (Module 2 se bana hua)
cd student-portfolio

# 2. Folder ko Git repo banao
git init
# → Initialized empty Git repository in /Users/you/student-portfolio/.git/

# 3. Pehli file banao (phir editor mein HTML content daalo)
touch index.html

# 4. Haalat dekho — index.html Untracked (red)
git status
# → Untracked files: index.html

# 5. File ko stage karo
git add index.html
# → (koi output nahi)

# 6. Confirm — ab staged (green, "new file:")
git status
# → Changes to be committed: new file: index.html

# 7. Pehli commit (snapshot save)
git commit -m "Add initial portfolio page"
# → [main (root-commit) a1b2c3d] Add initial portfolio page
# →  1 file changed, 12 insertions(+)

# 8. Confirm — working tree clean
git status
# → nothing to commit, working tree clean

# 9. History dekho
git log
git log --oneline
# → a1b2c3d (HEAD -> main) Add initial portfolio page

# 10. Us commit mein kya hua, detail mein
git show
# → commit a1b2c3d... + diff (index.html ki saari lines added)
```

### Lifecycle recap (is demo mein `index.html` ne jo safar kiya):
```
touch index.html     →  UNTRACKED   (git status: red)
git add index.html   →  STAGED      (git status: green, "new file:")
git commit ...       →  COMMITTED   (git status: working tree clean)
```

```
WORKING DIRECTORY  ──git add──►  STAGING AREA  ──git commit──►  LOCAL REPOSITORY
   index.html                     index.html                    [a1b2c3d] snapshot
```

---

# 📝 Part D — Practice Pack (Lesson Assessment)

> Jawab neeche **ANSWER KEY** section mein hain. Pehle khud try karo, phir check karo!

## D.1 — 5 MCQs

**Q1.** `git init` kya banati hai?
- A) Ek nayi commit
- B) Ek hidden `.git` folder jo folder ko repo bana deta hai
- C) Ek remote GitHub repository
- D) `index.html` file

**Q2.** `git status` mein **green** color ki file ka kya matlab hai?
- A) File Untracked hai
- B) File mein error hai
- C) File Staged hai (agli commit ke liye ready)
- D) File delete ho gayi

**Q3.** Successful `git add index.html` ka terminal output kya hota hai?
- A) `File added successfully`
- B) `Staged: index.html`
- C) Koi output nahi (silent)
- D) `1 file changed`

**Q4.** Git ke teen areas sahi order (kaam ka flow) mein kaun se hain?
- A) Staging Area → Working Directory → Local Repository
- B) Working Directory → Staging Area → Local Repository
- C) Local Repository → Staging Area → Working Directory
- D) Working Directory → Local Repository → Staging Area

**Q5.** `git log` aur `git show` mein sahi farak kya hai?
- A) Dono bilkul same hain
- B) `git log` commits ki list deta hai; `git show` ek commit ka detail + diff deta hai
- C) `git show` sirf list deta hai; `git log` diff deta hai
- D) `git log` files delete karta hai

## D.2 — 3 Command-Based Exercises

**E1.** `my-site` naam ka naya folder banao, uske andar jaao, aur use Git repository banao. (Hint: 3 commands.)

**E2.** Us repo mein `home.html` banao, use stage karo, aur `"Add home page"` message ke saath commit karo. (Hint: file banao → add → commit.)

**E3.** Commit karne ke baad, poori history ko **compact (one line per commit)** format mein dikhao, aur phir **latest commit ka diff** dekho. (Hint: do alag commands.)

## D.3 — 2 Debugging Questions

**DBG1.** Ek student yeh chala raha hai aur error aa raha hai:
```bash
$ git status
fatal: not a git repository (or any of the parent directories): .git
```
Bina koi file khoye yeh problem kaise fix karein? Error ka asli reason kya hai?

**DBG2.** Ek student ne yeh kiya:
```bash
$ git add index.html
$ # phir index.html ko editor mein edit kiya
$ git status
```
...aur `git status` `index.html` ko "Changes to be committed" AUR "Changes not staged for commit" **dono** mein dikha raha hai. Yeh kyun ho raha hai, aur poore latest change ko commit karne ke liye kya karein?

## D.4 — 1 Real-World Scenario

**SCN1.** Aap apne naye project par kaam shuru kar rahe ho. Aapke folder mein 3 files hain:
- `index.html` (aapka main page)
- `notes.txt` (aapke personal kaccha notes, inhe repo mein nahi chahiye)
- `style.css` (aapki styling)

Aapko sirf `index.html` aur `style.css` ko pehli commit mein daalna hai — `notes.txt` ko **nahi**. Step-by-step batao aap kaunsi commands chalaoge (init se commit tak), aur kaise confirm karoge ki `notes.txt` commit mein nahi gaya. (`.gitignore` ki detail Module 7 mein hai — yahaan sirf selective `git add` use karo.)

## D.5 — 1 Practical Assignment

**ASSIGN1 — "Mera Pehla Repo" 🏆**
`student-portfolio` project ko aage badhao:
1. `student-portfolio` ko Git repo banao (agar nahi hai).
2. `index.html` banao aur commit karo: `"Add initial portfolio page"`.
3. Ab ek nayi file `about.html` banao (kuch simple HTML daalo), use stage karo, aur commit karo: `"Add about page"`.
4. Phir `index.html` ko edit karo (apna phone number ya ek nayi line add karo), stage karo, aur commit karo: `"Update contact details on home page"`.
5. `git log --oneline` chala kar **teeno commits** dikhao.
6. `git show HEAD` chala kar apni **last commit ka diff** dikhao.

**Submit:** Apne terminal ka output (ya screenshots) jisme teeno commits `git log --oneline` mein dikh rahe hon, aur `git status` ke `working tree clean` ke saath.

---

# ✅ ANSWER KEY

> Pehle khud attempt karne ke baad hi yahaan dekho!

## MCQ Answers
| Q | Answer | Kyun |
|---|--------|------|
| **Q1** | **B** | `git init` ek hidden `.git` folder banata hai jo normal folder ko repo bana deta hai. (A commit=`commit`, C remote=GitHub par, D file aap khud banate ho.) |
| **Q2** | **C** | Green = file **Staged** hai (agli commit ke liye ready). Red = untracked/modified (not staged). |
| **Q3** | **C** | `git add` success par **kuch print nahi karti** (silent). Confirm `git status` se. |
| **Q4** | **B** | Working Directory → (git add) → Staging Area → (git commit) → Local Repository. |
| **Q5** | **B** | `git log` = commits ki history/list; `git show` = ek commit ka metadata + actual diff. |

## Command Exercise Answers

**E1.**
```bash
mkdir my-site
cd my-site
git init
```
(Ya ek line mein: `git init my-site` phir `cd my-site`.)

**E2.**
```bash
touch home.html          # (phir editor mein thoda HTML daalo)
git add home.html
git commit -m "Add home page"
```
Expected commit output (illustrative):
```
[main (root-commit) b2c3d4e] Add home page
 1 file changed, 1 insertion(+)
 create mode 100644 home.html
```

**E3.**
```bash
git log --oneline        # compact history (ek line per commit)
git show                 # ya: git show HEAD  → latest commit ka diff
```

## Debugging Answers

**DBG1.**
**Reason:** Student jis folder mein hai woh abhi Git repository nahi hai (`.git` folder nahi mila). `git status` tabhi kaam karta hai jab folder ek repo ho.
**Fix (koi file nahi khoyegi):** Us folder mein rehte hue `git init` chalao:
```bash
git init
git status   # ab theek chalega
```
(Agar student galti se galat folder mein tha, toh pehle `cd` se sahi project folder mein jao — tab shayad repo already exist karti ho.)

**DBG2.**
**Reason:** `git add` ne file ka **us waqt ka snapshot** stage kiya tha. Uske **baad** student ne file dubara edit ki. Toh ab:
- Staged version = purana (jo add kiya tha) → "Changes to be committed"
- Working Directory version = naya (edit ke baad) → "Changes not staged for commit"
Dono alag hain, isliye file dono jagah dikh rahi hai.
**Fix:** File ko dubara stage karo taaki naya change bhi aa jaaye:
```bash
git add index.html
git status     # ab sirf "Changes to be committed" mein dikhega
git commit -m "..."
```
**Seekh:** `git add` ke baad agar file edit karo, toh commit se pehle **dubara `git add`** zaroori hai.

## Real-World Scenario Answer

**SCN1.** Selective `git add` use karo — `notes.txt` ko kabhi stage mat karo:
```bash
git init
# teeno files banao / already present hain

git status                      # teeno Untracked (red) dikhengi

git add index.html style.css    # SIRF yeh do stage karo (notes.txt NAHI)

git status                      # index.html + style.css green (staged);
                                # notes.txt abhi bhi red (untracked) — yahi chahiye

git commit -m "Add home page and styles"

git status                      # notes.txt abhi bhi Untracked dikhega → confirm woh commit mein nahi gaya
```
**Confirm karne ka pakka tareeka:**
```bash
git show --stat     # ya: git ls-files
```
`git show --stat` sirf `index.html` aur `style.css` listed dikhayega — `notes.txt` nahi. `git ls-files` (tracked files ki list) mein bhi `notes.txt` nahi hoga.
**Note:** Isko permanently ignore karne ke liye `notes.txt` ko `.gitignore` mein daalte hain (Module 7).

## Practical Assignment — Expected Final State

Teeno commits ke baad `git log --oneline` aisa kuch dikhega (hashes **illustrative**, newest sabse upar):
```
c3d4e5f (HEAD -> main) Update contact details on home page
b2c3d4e Add about page
a1b2c3d Add initial portfolio page
```
Aur `git status`:
```
On branch main
nothing to commit, working tree clean
```
`git show HEAD` last commit (`"Update contact details..."`) ka diff dikhayega jisme `index.html` mein jo line aapne add ki woh `+` ke saath green dikhegi.

**✅ Self-check:** 3 commits history mein? Working tree clean? `git show HEAD` mein sirf aapka contact-line change? Toh assignment complete! 🎉

---

## 🧭 Module Recap

| Command | Ek line mein |
|---------|--------------|
| `git init` | Folder ko Git repo banata hai (`.git`) |
| `git status` | Abhi kya untracked/staged/modified hai — read-only |
| `git add` | Changes ko Staging Area mein daalta hai |
| `git commit` | Staging ka permanent snapshot save karta hai |
| `git log` | Commit history dikhata hai (newest upar) |
| `git show` | Ek commit ka detail + diff dikhata hai |

**Lifecycle:** Untracked → (`add`) → Staged → (`commit`) → Committed → (edit) → Modified → (`add`)...
**Teen Areas:** Working Directory → (`add`) → Staging Area → (`commit`) → Local Repository.

---

➡️ **Next:** [Module 5 — File Tracking](../level-2-daily-workflow/module-05-file-tracking.md) — jahaan hum aur files add karenge, changes track karenge, aur `git diff` seekhenge.
</content>
</invoke>
