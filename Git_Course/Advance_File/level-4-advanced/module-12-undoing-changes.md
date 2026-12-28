# Module 12 — Undoing Changes (Galtiyan Theek Karna)

> **Level 4 — Advanced Git**
> Project: **`student-portfolio`**
> Language: **Simple Hinglish**

---

## ⚠️ Module Warning — Pehle Yeh Padho

Is module ki kuch commands **DESTRUCTIVE** hain — matlab yeh aapka **kaam (work) permanently delete** kar sakti hain agar galat use ki jaayein.

Khaas taur par in teen ko lekar savdhaan raho:

| Command | Kitni khatarnaak | Kya delete karti hai |
|---------|------------------|----------------------|
| `git reset --hard` | 🔴 Bahut khatarnaak | Staging + working directory ke changes |
| `git clean` | 🔴 Bahut khatarnaak | Untracked files (jo kabhi commit nahi hui) |
| `git reset --mixed` | 🟡 Thoda khatarnaak | Sirf staging (working dir safe) |

**Golden safety rule:** Koi bhi destructive command chalane se pehle `git status` zaroor dekho, aur kuch important ho to pehle `git stash` ya commit kar lo.

Achhi khabar: Git ka ek **time machine** hai — `git reflog`. Isse hum neeche har khatarnaak command ke baad recovery dikhayenge. 💪

---

## Module ka Goal

Is module ke baad aap jaanoge:
- Working directory ke change ko kaise **wapas (undo)** karte hain → `git restore`
- Galti se stage ki hui file ko kaise **un-stage** karte hain → `git restore --staged`
- Commit(s) ko kaise **peeche le jaate hain** → `git reset` (`--soft` / `--mixed` / `--hard`)
- Commit ko kaise **safe tarike se undo** karte hain (history preserve) → `git revert`
- Untracked files ko kaise **saaf** karte hain → `git clean`
- Galti ke baad **recovery** kaise karte hain → `git reflog`

---

## Git ke Teen Area (Zaroori Recap)

Undo samajhne se pehle yeh teen jagah yaad rakho — yahi "state" hoti hain jinko hum change karte hain:

```
┌───────────────────┐   git add    ┌──────────────┐   git commit   ┌──────────────────┐
│ Working Directory │ ───────────► │ Staging Area │ ─────────────► │  Repository      │
│ (aapki files)     │              │   (Index)    │                │  (commits/HEAD)  │
└───────────────────┘              └──────────────┘                └──────────────────┘
```

Har undo command in teeno mein se kisi ek ya ek se zyada ko **wapas** kheenchti hai. Yahi poore module ki asli baat hai.

---

## Hamara Scenario (Continuity — `student-portfolio`)

Ab tak (Module 1–11) humne `student-portfolio` repo banaya, usme files add ki, commit ki, branch banayi, merge kari, GitHub pe push bhi kiya. Repo ab **local aur GitHub dono jagah** maujood hai.

Is module mein hum teen galtiyan jaan-boojh kar karenge aur unhe theek karenge:
1. `style.css` mein ek **bura edit** — usse undo karenge.
2. Ek file galti se **stage** kar denge — usse un-stage karenge.
3. Ek **galat commit** ho jayega — usse reset karenge, aur phir reflog se **recover** karenge.

Chalo shuru karte hain.

---

# COMMAND 1 — `git restore`

```
COMMAND:            git restore <file>
PURPOSE:            Working directory mein kisi file ke un-staged changes ko wapas last commit (ya staging) wali halat mein le aana.
WHY:                Aksar hum file edit karte hain, galti ho jaati hai, aur bina stage/commit kiye hi usse wapas purani halat chahiye hoti hai.
```

### 2. Command Introduction
`git restore <file>` kisi file ke **working directory** ke un-committed, un-staged changes ko **phenk deti hai** aur file ko wapas uski last saved (HEAD/commit) halat mein le aati hai.

### 3. Why Do We Need This?
Aapne `style.css` mein 20 line edit ki, phir socha "yaar yeh to sab galat ho gaya, mujhe purana wala chahiye". Manually undo karna mushkil. `git restore` ek second mein purani halat de deta hai.

### 4. Real-Life Analogy
Word document mein aapne bahut kuch type kiya, phir **Ctrl+Z (undo)** dabate ja kar last saved version pe aa gaye. `git restore` Git ka wahi "last saved pe wapas" button hai.

### 5. Command Syntax
```
git restore <file-name>
```

### 6. Syntax Breakdown
- `git restore` → restore karne wali command.
- `<file-name>` → kaunsi file wapas lani hai (e.g. `style.css`). Saari files ke liye `.` use karte hain.

### 7. Prerequisites
- Repo initialized ho (`git init` ho chuka ho).
- File pehle se tracked ho (ek baar commit ho chuki ho) — tabhi "purani halat" exist karti hai.

### 8. Before Executing (BEFORE STATE)
`student-portfolio` folder mein hum hain. `style.css` pehle commit ho chuki hai. Ab humne usme ek **bura change** kiya:

```
student-portfolio/
├── index.html
├── about.html
├── contact.html
└── style.css   ← isme humne galti se body background "black" kar diya (bura edit)
```

Pehle status aur diff dekhte hain:

```bash
git status
```
```
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   style.css

no changes added to commit (use "git add" and/or "git commit -a")
```

```bash
git diff style.css
```
```
diff --git a/style.css b/style.css
index 2b1c4af..9f3e7a1 100644
--- a/style.css
+++ b/style.css
@@ -1,4 +1,4 @@
 body {
-  background: #ffffff;
+  background: #000000;   /* bura edit — poora page kaala ho gaya */
   color: #222;
 }
```

> Dhyaan do: Git khud hint de raha hai — *"use git restore <file>... to discard changes"*.

### 9. Exact Terminal Command
```bash
git restore style.css
```

### 10. Expected Terminal Output
```
(no output)
```
> `git restore` success hone par **kuch print nahi** karti. Yeh "no news is good news" wali command hai.

### 11. After Executing (AFTER STATE)
`style.css` wapas `background: #ffffff;` wali halat mein aa gayi. Verify:

```bash
git status
```
```
On branch main
nothing to commit, working tree clean
```

Bura edit gaayab. Working tree clean. 🎉

### 12. Internal Working
Git `style.css` ka content **HEAD commit** (ya staging, agar wahan version ho) se uthata hai aur working directory ki file ko usse **overwrite** kar deta hai. Aapka bura edit disk se hat jaata hai.

### 13. Visual Flow
```
HEAD (last commit) ─── git restore style.css ──► Working Directory
   (purana sahi content)                            (overwrite ho gaya)
```

### 14. Command Variations
| Command | Kya karti hai |
|---------|---------------|
| `git restore style.css` | Working dir change wapas (un-staged) |
| `git restore .` | Saari modified files wapas |
| `git restore --staged style.css` | File ko un-stage (agle command mein detail) |
| `git restore --source=HEAD~1 style.css` | File ko ek-commit-pehle wale version se laao |
| `git restore -p style.css` | Patch mode — line-by-line poochega konsa change hatana hai |

### 15. Real-World Use Case
Developer ne debugging ke liye `console.log` / temporary CSS daal diye. Kaam ho gaya, ab un experimental changes ko ek jhatke mein hatana hai → `git restore <file>`.

### 16. Common Mistakes
- ❌ Soch kar ki yeh "un-stage" karti hai — nahi, bare `git restore` **working dir** ke changes hatati hai. Un-stage ke liye `--staged` chahiye.
- ❌ Un-tracked (nayi, kabhi commit na hui) file pe chalana — Git kahega `error: pathspec ... did not match`. Nayi file ke liye `git clean` chahiye.

### 17. Troubleshooting
```
error: pathspec 'newfile.txt' did not match any file(s) known to git
```
Matlab yeh file abhi tak tracked nahi hai. Untracked file hatane ke liye manually delete karo ya `git clean` dekho.

### 18. ⚠️ Risk & Recovery
> **⚠️ Risk:** `git restore <file>` ek **DESTRUCTIVE** command hai un changes ke liye jo abhi tak **stage/commit nahi hue**. Woh changes Git ke paas kahin save nahi the, isliye `git restore` ke baad woh **permanently chale jaate hain** — reflog bhi inhe wapas nahi la sakta.
>
> **Recovery:** Agar change important tha, restore se pehle `git stash` ya commit kar lo. Agar editor (VS Code) khula tha to editor ka local history / Ctrl+Z aakhri umeed hai. Isliye **restore se pehle hamesha `git diff` dekho**.

### 19. Student Practice
- **Easy:** `index.html` mein ek line change karo (stage mat karo), phir `git restore index.html` se wapas lao.
- **Medium:** Do files edit karo, sirf ek ko restore karo, `git status` se confirm karo.
- **Challenging:** `git restore --source=HEAD~1 style.css` se `style.css` ko ek commit pehle wali halat mein lao aur farak dekho.

### 20. Interview Preparation
- **Q:** `git restore` aur `git checkout -- file` mein kya farak hai?
  **A:** Dono working dir changes discard karte hain, lekin `git restore` naya, saaf, dedicated command hai (Git 2.23+). `git checkout` overloaded tha (branch switch + file restore dono), isliye confusing tha.
- **Q:** `git restore` ke changes reflog se wapas aate hain?
  **A:** Nahi. Un-staged/un-committed changes reflog mein nahi hote. Isliye yeh destructive hai.
- **Q:** Saari files ek saath kaise restore karein?
  **A:** `git restore .`
- **Scenario:** Aapne 5 files mein galat edit kiya, 2 ko rakhna hai 3 ko hatana hai. Kaise?
  **A:** Sirf un 3 files ke naam de do: `git restore file3 file4 file5` (ya `-p` se chun-chun ke).

---

# COMMAND 2 — `git restore --staged`

```
COMMAND:            git restore --staged <file>
PURPOSE:            Galti se stage (git add) ki hui file ko staging area se wapas nikaalna, bina uska content kharab kiye.
WHY:                Aksar hum "git add ." chala dete hain aur ek aisi file bhi stage ho jaati hai jisko commit nahi karna tha.
```

### 2. Command Introduction
`git restore --staged <file>` file ko **staging area se hata deti hai** (un-stage) lekin aapke working directory ke changes ko **chhoomti tak nahi**. Yeh purane `git reset HEAD <file>` ka naya aur saaf roop hai.

### 3. Why Do We Need This?
`git add .` ne galti se ek file stage kar di jo abhi commit ke liye ready nahi thi. Aapko woh commit se bahar rakhni hai par uska kaam bhi nahi khona.

### 4. Real-Life Analogy
Aap shopping cart (staging) mein 5 cheezein daal chuke ho. Billing (commit) se pehle ek cheez cart se **wapas shelf pe** rakh dete ho — cheez kharab nahi hui, bas cart se nikli. Working dir = shelf, cart = staging.

### 5. Command Syntax
```
git restore --staged <file-name>
```

### 6. Syntax Breakdown
- `git restore` → restore command.
- `--staged` → yeh flag kehta hai "staging area se nikaalo", working dir ko haath mat lagao.
- `<file-name>` → kaunsi file un-stage karni hai.

### 7. Prerequisites
- File abhi **staged** honi chahiye (`git add` ho chuka ho).

### 8. Before Executing (BEFORE STATE)
Humne `style.css` ko ek achhe edit ke saath update kiya aur `git add style.css` kar diya. Lekin ab realize hua ki isko abhi commit nahi karna — pehle `about.html` wala kaam poora karna hai.

```bash
git status
```
```
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
        modified:   style.css
```
> Git khud hint de raha hai: *"use git restore --staged <file>... to unstage"*.

### 9. Exact Terminal Command
```bash
git restore --staged style.css
```

### 10. Expected Terminal Output
```
(no output)
```

### 11. After Executing (AFTER STATE)
```bash
git status
```
```
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   style.css

no changes added to commit (use "git add" and/or "git commit -a")
```
File ab **"Changes to be committed"** se **"Changes not staged"** mein aa gayi. Content wahi hai (achha edit safe hai), bas staging se nikal gayi. ✅

### 12. Internal Working
Staging area (index) ko Git **HEAD** wali halat mein reset kar deta hai sirf us file ke liye. Working directory ki file untouched rehti hai. Isiliye content safe rehta hai.

### 13. Visual Flow
```
   HEAD                 Staging (Index)            Working Directory
    │                        │                           │
    │   git restore --staged │                           │
    └───────────────────────►│ (file HEAD jaisi ho gayi) │ (koi change nahi)
```

### 14. Command Variations
| Command | Kya karti hai |
|---------|---------------|
| `git restore --staged style.css` | Ek file un-stage |
| `git restore --staged .` | Saari staged files un-stage |
| `git reset HEAD style.css` | Purana tarika (same kaam) |
| `git reset style.css` | `git reset HEAD style.css` ka short form |

### 15. Real-World Use Case
Commit chhota aur meaningful rakhne ke liye developers galti se stage hui files ko un-stage karte hain taaki ek commit mein sirf related changes jaayein.

### 16. Common Mistakes
- ❌ `--staged` bhoolna → tab yeh working dir ka change udaa degi (destructive!). Un-stage karte waqt `--staged` likhna ZAROORI hai.
- ❌ Soch kar ki yeh file delete kar degi — nahi, yeh sirf staging se nikaalti hai.

### 17. Troubleshooting
Agar galti se `git restore style.css` (bina `--staged`) chala diya aur working change chala gaya — reflog yahan madad nahi karega. Isliye un-stage karte waqt flag double-check karo.

### 18. ⚠️ Risk & Recovery
> **⚠️ Risk:** `git restore --staged` khud mein **SAFE** hai — working dir ko haath nahi lagati. Khatra sirf tab hai jab `--staged` galti se chhoot jaaye.
>
> **Recovery:** Un-stage galti se ho jaaye to bas dobara `git add style.css` kar do — content to tha hi, kuch khoya nahi.

### 19. Student Practice
- **Easy:** Ek file edit karke `git add` karo, phir `git restore --staged` se un-stage karo.
- **Medium:** `git add .` se 3 files stage karo, sirf 1 ko un-stage rakho, baaki commit kar do.
- **Challenging:** Explain karo (comment likh kar) `git restore --staged file` aur `git restore file` ka exact farak.

### 20. Interview Preparation
- **Q:** Un-stage karne ke modern aur purane do tarike?
  **A:** Modern: `git restore --staged <file>`. Purana: `git reset HEAD <file>`.
- **Q:** `git restore --staged` content delete karti hai?
  **A:** Nahi, sirf staging se nikaalti hai. Working dir safe.
- **Q:** `git add .` ke baad ek file chhodni ho to?
  **A:** `git restore --staged <that-file>`.
- **Scenario:** Aapne `.env` (secret) galti se stage kar liya. Commit se pehle kya karein?
  **A:** `git restore --staged .env`, phir usse `.gitignore` mein daal do.

---

# `git restore` vs `git reset` — Ek Line Mein Farak

| Cheez | `git restore` | `git reset` |
|-------|---------------|-------------|
| Mainly kis level pe kaam | **Files** (working dir / staging) | **Commits** (branch pointer / HEAD) |
| Branch pointer hilaata hai? | Nahi | Haan (`reset <commit>`) |
| Modern/dedicated? | Haan (naya, saaf) | Purana, zyada powerful |
| Typical use | File ka change undo | Commit(s) peeche le jaana |

Yaad rakho: **restore = file-level undo**, **reset = commit-level undo**.

---

# COMMAND 3 — `git reset` (ab commits ki duniya mein)

```
COMMAND:            git reset [--soft | --mixed | --hard] <commit>
PURPOSE:            Current branch ke HEAD ko kisi purane commit pe le jaana, aur (mode ke hisaab se) staging + working dir ko bhi badalna.
WHY:                Jab recent commit(s) galat ho jaayein aur unhe history se peeche le jaana ho (local branch pe).
```

### 2. Command Introduction
`git reset <commit>` current branch ke pointer (HEAD) ko **peeche** us commit pe le jaata hai. Mode (`--soft`, `--mixed`, `--hard`) decide karta hai ki **staging** aur **working directory** ka kya hoga.

### 3. Why Do We Need This?
Aapne jaldi mein ek commit kar diya jo adhoora/galat tha. Ab usse history se hatana hai (branch abhi sirf local hai, kisi ke saath share nahi hui) — `git reset` yahi karta hai.

### 4. Real-Life Analogy
Book padhte waqt aap apna **bookmark** (HEAD) pichle page pe rakh dete ho. Soft/mixed/hard decide karta hai ki jo notes (staging) aur jo pencil-likhai (working dir) thi woh rahegi ya mit jaayegi.

### 5. Command Syntax
```
git reset [--soft | --mixed | --hard] <commit-ref>
```

### 6. Syntax Breakdown
- `git reset` → reset command.
- `--soft / --mixed / --hard` → mode (neeche teeno alag-alag padhenge). Mode na do to **default `--mixed`**.
- `<commit-ref>` → kahan tak peeche jaana — `HEAD~1` (ek commit peeche), ya SHA (e.g. `a1b2c3d`).

### 7. Prerequisites
- Kam se kam ek commit ho.
- Commit **share na hui ho** (push na hui ho) — share hui history pe reset se bachna chahiye.

---

## 🔑 Teen Reset Modes — Kaun Kya Chhoota Hai (Most Important Diagram)

Yeh diagram is poore module ka dil hai. Teeno mode HEAD to peeche le jaate hain, par staging aur working dir ka alag-alag haal karte hain:

```
                         HEAD      Staging Area      Working Directory
                       (commit)      (Index)            (aapki files)
                      ──────────   ─────────────      ─────────────────
git reset --soft  →   ⟲ peeche      ✅ waisa rahe       ✅ waisa rahe
git reset --mixed →   ⟲ peeche      ⟲ reset ho jaaye    ✅ waisa rahe      (DEFAULT)
git reset --hard  →   ⟲ peeche      ⟲ reset ho jaaye    💥 reset ho jaaye  (DESTRUCTIVE)

Legend:  ⟲ = peeche le jaata/reset    ✅ = safe/unchanged    💥 = changes DELETE
```

Yaad karne ka easy tarika:
- **soft** = sirf HEAD hila → changes **staged** padi rehti hain (commit karne ko ready).
- **mixed** = HEAD + staging reset → changes **working dir mein modified** padi rehti hain (un-staged).
- **hard** = sab reset → changes **gaayab** (💥 khatarnaak).

---

# COMMAND 3a — `git reset --soft`

```
COMMAND:            git reset --soft HEAD~1
PURPOSE:            Last commit ko "khol dena" — commit undo, par uske changes STAGED rehte hain.
WHY:                Jab aapko last commit ka message theek karna ho ya usme kuch aur add karke dobara commit karna ho.
```

### 8. Before Executing (BEFORE STATE)
Humne `style.css` update karke commit kar diya, par message galat tha: `"stuff"`. Hum chahte hain commit undo ho par changes bache rahein taaki achhe message se dobara commit karein.

```bash
git log --oneline
```
```
f3a9c21 (HEAD -> main) stuff          ← yeh galat-message commit
b7e4d02 Add about page
a1c2e30 Initial commit
```
> `f3a9c21` ek **illustrative SHA** hai (real repo mein alag hoga).

### 9. Exact Terminal Command
```bash
git reset --soft HEAD~1
```

### 10. Expected Terminal Output
```
(no output)
```

### 11. After Executing (AFTER STATE)
```bash
git log --oneline
```
```
b7e4d02 (HEAD -> main) Add about page
a1c2e30 Initial commit
```
Commit `f3a9c21` HEAD se hat gaya, PAR:
```bash
git status
```
```
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
        modified:   style.css
```
Changes **staged** padi hain! Ab achhe message se dobara commit:
```bash
git commit -m "Update body styling in style.css"
```

### 12. Internal Working
Git sirf **branch pointer (HEAD)** ko `HEAD~1` pe le jaata hai. Staging aur working dir ko **chhoota tak nahi**. Isliye purane commit ke changes staging mein jaise the waise rehte hain.

### 13. Visual Flow
```
Before:  a1c2e30 ── b7e4d02 ── f3a9c21 (HEAD)   [changes committed]
                              ▲
After:   a1c2e30 ── b7e4d02 (HEAD)   + style.css STAGED   [commit khul gaya]
```

### 14. Command Variations
| Command | Kya karti hai |
|---------|---------------|
| `git reset --soft HEAD~1` | 1 commit undo, changes staged |
| `git reset --soft HEAD~3` | 3 commits ko ek saath undo (squash-like), sab staged |

### 15. Real-World Use Case
Teen chhoti-chhoti commits ko **ek clean commit** mein milana (squash) — `git reset --soft HEAD~3` phir ek naya commit.

### 16. Common Mistakes
- ❌ Soch kar ki `--soft` changes delete karega — nahi, `--soft` sabse safe hai.
- ❌ `--amend` ke bajaye soft reset use karna jahan sirf message badalna tha (dono chalta hai, `--amend` chhota hai).

### 17. Troubleshooting
Agar `HEAD~1` ke bajaye zyada peeche chale gaye, to `git reflog` se wapas aa sakte ho (neeche dikhaya hai).

### 18. ⚠️ Risk & Recovery
> **⚠️ Risk:** `git reset --soft` **SAFE** hai — koi change delete nahi hota, sab staged rehta hai. Sirf commit "khulta" hai.
>
> **Recovery:** Galti se undo kiya? `git reflog` se purani commit SHA dhoondo aur `git reset --soft <SHA>` se wapas.

### 19. Student Practice
- **Easy:** Ek dummy commit karo, `git reset --soft HEAD~1` se undo karke dobara better message se commit karo.
- **Medium:** 2 commits ko soft reset se ek commit mein squash karo.
- **Challenging:** Soft reset ke baad `git status` aur `git log` dono se prove karo kya hua.

### 20. Interview Preparation
- **Q:** `--soft` reset ke baad changes kahan hote hain? **A:** Staging area mein (committed ready).
- **Q:** Last commit ka sirf message badalna ho? **A:** `git commit --amend` ya `reset --soft HEAD~1` phir re-commit.
- **Q:** Squash kaise? **A:** `git reset --soft HEAD~N` phir ek naya commit.
- **Scenario:** 3 WIP commits ko ek clean commit banana hai. **A:** `git reset --soft HEAD~3 && git commit -m "Feature X"`.

---

# COMMAND 3b — `git reset --mixed` (DEFAULT)

```
COMMAND:            git reset --mixed HEAD~1   (ya sirf: git reset HEAD~1)
PURPOSE:            Last commit undo + staging bhi reset, PAR working dir ke changes bach jaate hain (modified/un-staged).
WHY:                Jab commit undo karke changes ko dobara review/re-stage karna ho.
```

### 8. Before Executing (BEFORE STATE)
Last commit undo karna hai aur chahte hain changes **un-staged** ho jaayein taaki hum decide karein kya-kya stage karna hai.
```bash
git log --oneline
```
```
c4d5e60 (HEAD -> main) Update contact form
b7e4d02 Add about page
a1c2e30 Initial commit
```

### 9. Exact Terminal Command
```bash
git reset --mixed HEAD~1
```
> `--mixed` default hai, isliye `git reset HEAD~1` bhi yahi karta hai.

### 10. Expected Terminal Output
```
Unstaged changes after reset:
M       contact.html
```

### 11. After Executing (AFTER STATE)
```bash
git status
```
```
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   contact.html
```
Commit undo + staging khaali, PAR `contact.html` ke changes **working dir mein modified** padi hain. Ab chahe to `git add` + commit, ya aur edit karo.

### 12. Internal Working
Git HEAD ko peeche le jaata hai **aur** staging area ko HEAD jaisa reset kar deta hai. Working directory ko haath nahi lagata — isliye changes modified dikhte hain.

### 13. Visual Flow
```
Before:  ...b7e4d02 ── c4d5e60 (HEAD)   [committed]
After:   ...b7e4d02 (HEAD)   + contact.html MODIFIED (un-staged)
```

### 14. Command Variations
| Command | Kya karti hai |
|---------|---------------|
| `git reset HEAD~1` | Default mixed — 1 commit undo |
| `git reset` (bina commit) | Saari staged files un-stage (HEAD pe) |
| `git reset <SHA>` | Us SHA tak mixed reset |

### 15. Real-World Use Case
Ek bada commit galti se ho gaya; developer usse undo karke changes ko chhote-chhote logical commits mein tod-ta hai.

### 16. Common Mistakes
- ❌ Samajhna ki mixed changes delete karta hai — nahi, working dir safe hai.
- ❌ `git reset` ko `git reset --hard` samajh lena — bina flag wala **mixed** hai, hard nahi (shukar hai 😅).

### 17. Troubleshooting
Zyada peeche chale gaye? `git reflog` + `git reset <SHA>`.

### 18. ⚠️ Risk & Recovery
> **⚠️ Risk:** `git reset --mixed` ka commit-undo **safe hai** (working dir ke changes bach jaate hain). Lekin yaad rakho — staging reset ho jaata hai.
>
> **Recovery:** Galat jagah reset? `git reflog` se original HEAD SHA lo, phir `git reset --mixed <SHA>`.

### 19. Student Practice
- **Easy:** Ek commit karo, `git reset HEAD~1`, phir `git status` mein modified file dekho.
- **Medium:** Mixed reset ke baad file ko dobara stage karke commit karo.
- **Challenging:** Likho ki `--soft` ke status output aur `--mixed` ke status output mein kya farak dikhta hai.

### 20. Interview Preparation
- **Q:** `git reset` ka default mode? **A:** `--mixed`.
- **Q:** `--soft` vs `--mixed` ek line? **A:** soft → changes staged rehte; mixed → changes un-staged (modified) rehte.
- **Q:** Saari files un-stage karni ho? **A:** `git reset` (bina argument).
- **Scenario:** Ek fat commit ko chhote commits mein todna hai. **A:** `git reset HEAD~1` phir selective `git add` + multiple commits.

---

# COMMAND 3c — `git reset --hard` 🔴 DESTRUCTIVE

```
COMMAND:            git reset --hard HEAD~1
PURPOSE:            HEAD + staging + working directory — teeno ko us commit pe reset. Un-committed changes GAAYAB.
WHY:                Jab aapko commit AUR uske saare changes bilkul mita dene hain (clean slate chahiye).
```

> ### 🔴 BADA WARNING — Padho se Pehle Chalao
> `git reset --hard` aapke **working directory ke un-committed changes ko permanently delete** kar deta hai. Yeh is module ki sabse khatarnaak reset hai. **Chalane se pehle hamesha `git status` dekho aur ensure karo koi zaroori un-committed kaam nahi hai.**

### 8. Before Executing (BEFORE STATE)
Humne `style.css` mein ek poora-ka-poora **bekaar experiment** commit kar diya jisko bilkul mita dena hai — na commit chahiye, na uske changes. (Branch local hai, push nahi hui.)
```bash
git log --oneline
```
```
e9f8a70 (HEAD -> main) WIP broken css experiment     ← poori tarah mitana hai
b7e4d02 Add about page
a1c2e30 Initial commit
```

### 9. Exact Terminal Command
```bash
# ⚠️ Pehle safety check:
git status
# agar koi zaroori un-committed change NAHI hai, tabhi:
git reset --hard HEAD~1
```

### 10. Expected Terminal Output
```
HEAD is now at b7e4d02 Add about page
```

### 11. After Executing (AFTER STATE)
```bash
git log --oneline
```
```
b7e4d02 (HEAD -> main) Add about page
a1c2e30 Initial commit
```
```bash
git status
```
```
On branch main
nothing to commit, working tree clean
```
Commit `e9f8a70` AUR uske saare changes gaayab. Working tree bilkul saaf. (Agar woh changes waqai chahiye the — ghabrao mat, neeche **reflog recovery** hai.)

### 12. Internal Working
Git teeno ko ek saath move/overwrite karta hai: HEAD → target commit, index (staging) → target jaisa, working directory → target jaisa. Un-committed changes kahin save nahi the, isliye disk se mit jaate hain. **Lekin** jo commit (`e9f8a70`) tha woh abhi bhi Git ke internal object database mein hai aur **reflog** se laaya ja sakta hai (jab tak garbage-collect na ho, aam taur par kuch hafte).

### 13. Visual Flow
```
Before:  a1c2e30 ── b7e4d02 ── e9f8a70 (HEAD)    [+ committed changes]
After:   a1c2e30 ── b7e4d02 (HEAD)               [staging + working dir bhi reset 💥]

         e9f8a70 ab "orphan" hai — reflog mein abhi bhi dikh sakta hai
```

### 14. Command Variations
| Command | Kya karti hai |
|---------|---------------|
| `git reset --hard HEAD~1` | 1 commit + changes mitao |
| `git reset --hard HEAD` | Staging + working dir ke saare un-committed changes mitao (commits nahi) |
| `git reset --hard <SHA>` | Us exact commit pe sab reset |
| `git reset --hard origin/main` | Local ko remote jaisa force-match (local changes 💥) |

### 15. Real-World Use Case
Local branch pe ek bura experiment poori tarah chaupat ho gaya aur developer chahta hai bilkul **clean slate** — `git reset --hard` se ek second mein wapas known-good state.

### 16. Common Mistakes
- ❌ Bina `git status` dekhe chala dena → zaroori un-committed kaam gaya.
- ❌ **Shared/pushed branch** pe `--hard` + force push → team ki history toot jaati hai. Shared history pe `revert` use karo.
- ❌ Soch kar ki undo "Ctrl+Z" jaisa turant milega — milega par sirf reflog se, aur woh bhi un-committed changes ke liye nahi.

### 17. Troubleshooting
Galti ho gayi? Seedha neeche **reflog** section padho — illustrative SHA ke saath poora recovery hai.

### 18. 🔴 Risk & Recovery (ZAROORI)
> **⚠️ Risk:** `git reset --hard` **un-committed changes permanently delete** kar deta hai — yeh reflog se bhi wapas nahi aate (woh kabhi commit hi nahi hue the). Commit kiye hue changes reflog se wapas aa sakte hain.
>
> **Recovery (committed cheez ke liye):**
> ```bash
> git reflog
> # maan lo output:
> #   b7e4d02 HEAD@{0}: reset: moving to HEAD~1
> #   e9f8a70 HEAD@{1}: commit: WIP broken css experiment   ← yeh wapas chahiye
> git reset --hard e9f8a70     # ya: git reset --hard HEAD@{1}
> ```
> Isse `e9f8a70` wapas HEAD ban jaayega aur uske changes laut aayenge.
>
> **Safety tip:** `--hard` se pehle `git stash` ya `git branch backup-abc` bana lo — dono-paise-vaali-insurance.

### 19. Student Practice
- **Easy:** Ek dummy commit + file edit karo, `git status` check karke phir soch-samajh ke `git reset --hard HEAD~1` chalao, result dekho.
- **Medium:** `--hard` ke baad `git reflog` se usi commit pe wapas aao.
- **Challenging:** `git reset --hard HEAD` aur `git reset --hard HEAD~1` ka farak experiment karke likho.

### 20. Interview Preparation
- **Q:** `--hard` sabse khatarnaak kyun? **A:** Working dir + staging + HEAD teeno reset karta hai; un-committed changes permanently chale jaate hain.
- **Q:** `--hard` ke baad undo? **A:** Agar commit tha → `git reflog` + `git reset --hard <SHA>`. Un-committed change → recover nahi hoga.
- **Q:** Shared branch pe `--hard` safe hai? **A:** Nahi — `git revert` use karo.
- **Scenario:** Local branch poora corrupt experiment, clean chahiye. **A:** `git reset --hard <last-good-SHA>` (pehle backup branch bana ke).

---

# COMMAND 4 — `git revert` (SAFE undo — history ke saath)

```
COMMAND:            git revert <commit>
PURPOSE:            Kisi purane commit ke changes ko ULTA karne wala ek NAYA commit banana — history delete kiye bina.
WHY:                Jab commit SHARED/pushed ho chuki ho; history rewrite kiye bina usse undo karna ho.
```

### 2. Command Introduction
`git revert <commit>` us commit ke changes ko ulta (inverse) kar ke ek **naya commit** banata hai. Purani history **rehti hai** — bas uske upar ek "undo commit" lag jaata hai.

### 3. Why Do We Need This?
`reset` history ko peeche kheench deta hai — yeh shared branch pe khatarnaak hai (sabki history toot jaati hai). `revert` safe hai: koi commit delete nahi hota, team ko koi dikkat nahi.

### 4. Real-Life Analogy
Account mein galat entry ho gayi. Aap purani entry **mitate nahi** (audit ke liye), balki ek **reversing entry** daal dete ho jo usse cancel kar de. `git revert` yahi karta hai.

### 5. Command Syntax
```
git revert <commit-ref>
```

### 6. Syntax Breakdown
- `git revert` → revert command.
- `<commit-ref>` → kaunsa commit ulta karna hai (SHA ya `HEAD`, `HEAD~2` etc.).

### 7. Prerequisites
- Working tree clean ho (ya revert se pehle commit/stash kar lo).
- Jis commit ko revert karna hai uska SHA pata ho (`git log`).

### 8. Before Executing (BEFORE STATE)
Humne `style.css` ka ek change commit karke **GitHub pe push bhi kar diya**. Ab pata chala woh change buggy tha. Shared hai, isliye `reset` nahi — `revert` karenge.
```bash
git log --oneline
```
```
d2c3b40 (HEAD -> main, origin/main) Change nav color (buggy)   ← isse undo karna hai
b7e4d02 Add about page
a1c2e30 Initial commit
```

### 9. Exact Terminal Command
```bash
git revert d2c3b40
```
> Yeh ek editor khol sakta hai commit message ke liye (default message pehle se bhara hota hai). Editor skip karne ko: `git revert d2c3b40 --no-edit`.

### 10. Expected Terminal Output
```
[main 7a1f9c3] Revert "Change nav color (buggy)"
 1 file changed, 1 insertion(+), 1 deletion(-)
```

### 11. After Executing (AFTER STATE)
```bash
git log --oneline
```
```
7a1f9c3 (HEAD -> main) Revert "Change nav color (buggy)"
d2c3b40 Change nav color (buggy)
b7e4d02 Add about page
a1c2e30 Initial commit
```
Dekho — buggy commit `d2c3b40` **abhi bhi history mein hai**, uske upar ek naya revert commit `7a1f9c3` lag gaya jisne change ko ulta kar diya. Ab safely push:
```bash
git push
```

### 12. Internal Working
Git `d2c3b40` ka diff nikaalta hai aur uska **inverse** (jo add hua tha woh remove, jo remove hua tha woh add) working dir + staging pe apply karke ek naya commit bana deta hai. History linear aur safe rehti hai.

### 13. Visual Flow
```
Before:  a1c2e30 ── b7e4d02 ── d2c3b40 (HEAD)        [buggy change]
After:   a1c2e30 ── b7e4d02 ── d2c3b40 ── 7a1f9c3 (HEAD)
                                              ▲
                                   "undo commit" (d2c3b40 ko cancel karta)
```

### 14. Command Variations
| Command | Kya karti hai |
|---------|---------------|
| `git revert <SHA>` | Us ek commit ko undo (naya commit) |
| `git revert <SHA> --no-edit` | Bina editor khole, default message se |
| `git revert HEAD~2..HEAD` | Range of commits revert |
| `git revert -n <SHA>` | Revert karo par commit mat karo (staging mein chhodo) |
| `git revert --abort` | Beech mein conflict aaya to revert cancel |

### 15. Real-World Use Case
Production branch pe ek PR merge hua aur bug aa gaya. Team us merge/commit ko `git revert` karti hai — history intact, sabke paas clean pull.

### 16. Common Mistakes
- ❌ Shared commit pe `reset` use karna (history toot-ti). → `revert` use karo.
- ❌ Conflict aane par ghabra jaana — resolve karke `git revert --continue`, ya `git revert --abort`.

### 17. Troubleshooting
```
error: could not revert ... after resolving the conflicts, mark the corrected paths
```
Matlab revert ke dauraan conflict. Files theek karo → `git add` → `git revert --continue`. Cancel karna ho → `git revert --abort`.

### 18. ✅ Risk & Recovery
> **⚠️ Risk:** `git revert` sabse **SAFE undo** hai — kuch delete nahi hota, sirf ek naya commit banta hai. Sirf dhyaan: yeh ek extra commit add karta hai.
>
> **Recovery:** Revert bhi galat laga? Us revert commit ko **dobara revert** kar do (`git revert 7a1f9c3`) — change wapas aa jaayega. Ya push se pehle ho to `git reset --hard HEAD~1`.

### 19. Student Practice
- **Easy:** Ek commit karo, `git revert HEAD --no-edit` se undo karke `git log` dekho.
- **Medium:** Revert ke baad us revert ko dobara revert karke original change wapas lao.
- **Challenging:** Ek file mein aisa change karo jo revert pe conflict de, phir conflict resolve karke `--continue`.

### 20. Interview Preparation
- **Q:** `git revert` aur `git reset` ka core farak? **A:** revert → naya commit bana ke undo (history safe, shared ke liye). reset → HEAD peeche (history rewrite, local ke liye).
- **Q:** Shared/pushed commit undo karne ka sahi tarika? **A:** `git revert`.
- **Q:** Revert commit ko undo? **A:** Usse dobara revert karo.
- **Scenario:** Production pe buggy commit already push ho chuki. **A:** `git revert <SHA>` phir `git push` — safe.

---

# `git reset` vs `git revert` — Side by Side (Ahem Comparison)

| Pehlu | `git reset` | `git revert` |
|-------|-------------|--------------|
| History ka kya hota | **Rewrite** (commit hat jaata/pointer peeche) | **Preserve** (naya commit add hota) |
| Naya commit banta? | Nahi | Haan (inverse commit) |
| Local ya shared? | **Local / un-pushed** branch | **Shared / pushed** branch (safe) |
| Khatarnaak? | `--hard` bahut; soft/mixed mild | Safe |
| Recovery | `git reflog` | Dobara revert |
| Ek line | "Jaise kuch hua hi nahi" | "Galti maanli, ulta karke theek kiya" |

**Rule of thumb:** Commit abhi tak sirf aapke paas (local)? → `reset` theek. Commit push/share ho chuki? → **hamesha `revert`.**

---

# COMMAND 5 — `git clean` 🔴 DESTRUCTIVE

```
COMMAND:            git clean -fd
PURPOSE:            Working directory se UNTRACKED files/folders ko delete karna (jo kabhi git add/commit nahi hui).
WHY:                Build output, temp files, galti se bani files ka kabaad saaf karne ke liye.
```

> ### 🔴 BADA WARNING
> `git clean` un **untracked** files ko **permanently delete** kar deta hai jo Git ke paas kahin save nahi hain — yeh reflog se bhi wapas nahi aati. **Hamesha pehle `-n` (dry run) chalao** taaki pata chale kya-kya delete hoga.

### 2. Command Introduction
`git clean` un files ko hataata hai jo **untracked** hain (Git track nahi kar raha). `git restore`/`reset` sirf tracked files pe kaam karte hain — untracked kabaad ke liye `git clean` hai.

### 3. Why Do We Need This?
`git reset --hard` tracked cheezein saaf karta hai par untracked files (jaise `temp.log`, `node_modules/`, galti se banaye draft) chhod deta hai. Poora clean slate chahiye to `git clean`.

### 4. Real-Life Analogy
Ghar ki safai mein aap apni zaroori cheezein (tracked) nahi phenkte, par jo random kabaad (untracked) pada hai usse kachre mein daal dete ho. `git clean` wahi kachra-safai hai.

### 5. Command Syntax
```
git clean [-n | -f] [-d] [-x]
```

### 6. Syntax Breakdown
- `-n` → **dry run** (sirf dikhao kya delete hoga, delete MAT karo). **Hamesha pehle yeh.**
- `-f` → **force** (actually delete karo; Git safety ke liye `-f` maangta hai).
- `-d` → directories bhi (untracked folders).
- `-x` → `.gitignore` wali ignored files bhi delete (extra khatarnaak).

### 7. Prerequisites
- Kuch untracked files honi chahiye (warna kuch delete nahi hoga).

### 8. Before Executing (BEFORE STATE)
Humne galti se kuch temp files bana di `student-portfolio` mein:
```bash
git status
```
```
On branch main
Untracked files:
  (use "git add <file>..." to include in what will be committed)
        debug.log
        temp/
        notes-draft.txt

nothing added to commit but untracked files present (use "git add" to track)
```

### 9. Exact Terminal Command
```bash
# ⚠️ STEP 1 — pehle dry run (kuch delete nahi hoga, sirf list):
git clean -n -d
```
```
Would remove debug.log
Would remove notes-draft.txt
Would remove temp/
```
```bash
# STEP 2 — list theek lage tabhi actually delete:
git clean -f -d
```

### 10. Expected Terminal Output
```
Removing debug.log
Removing notes-draft.txt
Removing temp/
```

### 11. After Executing (AFTER STATE)
```bash
git status
```
```
On branch main
nothing to commit, working tree clean
```
Saari untracked files/folders delete. Working tree ekdum saaf.

### 12. Internal Working
Git working directory scan karta hai, un entries ko dhoondta hai jo na tracked hain na ignored (ya `-x` ke saath ignored bhi), aur unhe **disk se delete** kar deta hai. Yeh files kabhi staged/committed nahi thi, isliye Git database mein inka koi record nahi — recovery possible nahi.

### 13. Visual Flow
```
Working Directory (untracked kabaad)
        │  git clean -fd
        ▼
Working Directory (saaf — untracked files disk se gaayab 💥)
```

### 14. Command Variations
| Command | Kya karti hai |
|---------|---------------|
| `git clean -n` | Dry run (sirf files) |
| `git clean -nd` | Dry run (files + folders) — **safest preview** |
| `git clean -f` | Untracked files delete |
| `git clean -fd` | Untracked files + folders delete |
| `git clean -fdx` | Upar wala + `.gitignore` wali ignored files bhi (🔴 extra khatarnaak) |
| `git clean -fdi` | Interactive — chun-chun ke delete |

### 15. Real-World Use Case
CI/build ke baad ya experiment ke baad project folder ko ekdum fresh karna; `node_modules`/build output hatana (dhyaan: `-x` zaroori ho sakta hai agar woh ignored hain).

### 16. Common Mistakes
- ❌ Seedha `git clean -fd` bina `-n` — zaroori untracked file (jaise local-only config) gayi.
- ❌ `-x` lagana bina soche — `.env` jaisi ignored but important file bhi delete ho sakti hai.
- ❌ Sochna `git reset --hard` untracked bhi hataata — nahi, untracked ke liye `git clean` alag chahiye.

### 17. Troubleshooting
```
fatal: clean.requireForce defaults to true and neither -i, -n, nor -f given; refusing to clean
```
Matlab aapne sirf `git clean` chalaya. Git safety ke liye `-n`, `-f`, ya `-i` maangta hai. Pehle `git clean -n` chalao.

### 18. 🔴 Risk & Recovery
> **⚠️ Risk:** `git clean` untracked files **permanently delete** karta hai. Yeh files Git mein kabhi save nahi hui, isliye **reflog bhi inhe wapas nahi la sakta**. `-x` to ignored important files bhi uda sakta hai.
>
> **Recovery:** Git-level recovery **nahi** hai. Sirf OS-level: Recycle Bin/Trash (agar gaya ho), editor local history, ya backup. **Isliye hamesha `-n` dry run pehle** — yahi aapki asli recovery hai (prevention).

### 19. Student Practice
- **Easy:** 2 temp files banao, `git clean -nd` se preview karo (delete mat karo).
- **Medium:** `git clean -fd` se unhe actually delete karke `git status` se confirm karo.
- **Challenging:** Ek ignored file banao (`.gitignore` mein daal ke), dekho normal `git clean -fd` usse chhodta hai par `-x` delete karta hai.

### 20. Interview Preparation
- **Q:** `git clean` kis tarah ki files hataata hai? **A:** Untracked (aur `-x` se ignored bhi).
- **Q:** `-n` kyun important? **A:** Dry run — pehle dikhata hai kya delete hoga, bina delete kiye.
- **Q:** `git reset --hard` untracked hataata hai? **A:** Nahi, uske liye `git clean` chahiye.
- **Scenario:** Build ke baad folder fully fresh chahiye (ignored bhi). **A:** `git clean -n -d -x` (preview) phir `git clean -f -d -x`.

---

# COMMAND 6 — `git reflog` (Time Machine / Safety Net)

```
COMMAND:            git reflog
PURPOSE:            HEAD ne jahan-jahan move kiya uski poori local history dikhana — taaki "khoye" commits ko wapas laaya ja sake.
WHY:                reset/rebase/checkout ke baad agar commit "gayab" ho jaaye, reflog usse dhoondh ke recover karne deta hai.
```

### 2. Command Introduction
`git reflog` ek local log hai jo har baar jab HEAD move hota hai (commit, reset, checkout, merge, rebase) usko record karta hai. Iski wajah se `reset --hard` jaisi galti ke baad bhi commits recover ho sakti hain.

### 3. Why Do We Need This?
Aapne `git reset --hard` ya galat rebase chala ke ek commit "kho" diya. `git log` mein woh nahi dikhta. Par `git reflog` mein uska SHA abhi bhi hota hai — wahan se wapas la sakte ho.

### 4. Real-Life Analogy
Browser ka **History** — aapne tab band kar di, par history mein us page ka link abhi bhi hai, click karke wapas khol sakte ho. `git reflog` Git ki history hai.

### 5. Command Syntax
```
git reflog
```

### 6. Syntax Breakdown
- `git reflog` → HEAD movements ki list (newest upar). Har entry: `<SHA> HEAD@{n}: <action>`.

### 7. Prerequisites
- Repo mein commits/moves ho chuke hon. Reflog **local** hota hai (clone mein nahi aata).

### 8. Before Executing (BEFORE STATE)
Maan lo humne galti se achhi commit ko `git reset --hard HEAD~1` se uda diya aur ab wapas chahiye:
```bash
git log --oneline
```
```
b7e4d02 (HEAD -> main) Add about page
a1c2e30 Initial commit
```
> Woh "khoyi" commit `git log` mein nahi dikh rahi.

### 9. Exact Terminal Command
```bash
git reflog
```

### 10. Expected Terminal Output
```
b7e4d02 (HEAD -> main) HEAD@{0}: reset: moving to HEAD~1
e9f8a70 HEAD@{1}: commit: Important work I thought I lost
b7e4d02 HEAD@{2}: commit: Add about page
a1c2e30 HEAD@{3}: commit (initial): Initial commit
```
> Dekho `HEAD@{1}` pe `e9f8a70` — yahi khoyi hui commit hai! (illustrative SHA)

### 11. After Executing (AFTER STATE) — Recovery
Ab us commit pe wapas:
```bash
git reset --hard e9f8a70
# ya equivalently:
git reset --hard HEAD@{1}
```
```
HEAD is now at e9f8a70 Important work I thought I lost
```
```bash
git log --oneline
```
```
e9f8a70 (HEAD -> main) Important work I thought I lost
b7e4d02 Add about page
a1c2e30 Initial commit
```
Khoyi commit wapas! 🎉 (Alternative: `git branch rescue e9f8a70` se usse ek nayi branch pe safe kar lo.)

### 12. Internal Working
Git `.git/logs/HEAD` file mein har HEAD update likhta hai. `reset`/`rebase`/`checkout` purani commit ko history se hataate hain par Git ka object abhi bhi database mein hota hai (jab tak `gc` na kare, aam taur par ~90 din). reflog us object ka SHA yaad rakhta hai, isliye wapas ja sakte ho.

### 13. Visual Flow
```
git reflog  →  HEAD@{0}, HEAD@{1}, HEAD@{2}, ...   (har move ka record)
                              │
                 khoye commit ka SHA dhoondo
                              ▼
         git reset --hard <SHA>   /   git branch rescue <SHA>
```

### 14. Command Variations
| Command | Kya karti hai |
|---------|---------------|
| `git reflog` | HEAD ki saari movements |
| `git reflog show main` | Ek specific branch ka reflog |
| `git reset --hard HEAD@{2}` | Us point pe wapas jump |
| `git branch rescue HEAD@{1}` | Khoyi commit ko nayi branch pe bachao (safest recovery) |
| `git checkout HEAD@{1}` | Us state ko dekho (detached HEAD) |

### 15. Real-World Use Case
Galat rebase ke baad commits "gayab" — senior developer `git reflog` se original HEAD dhoond ke `git reset --hard <SHA>` se poori branch wapas le aata hai. Yeh Git ka sabse bada "bachaav" tool hai.

### 16. Common Mistakes
- ❌ Reflog ko bhoolna aur maan lena ki kaam hamesha ke liye gaya.
- ❌ Clone ke baad socha reflog bhi aayega — nahi, reflog **local-only** hota hai.
- ❌ Bahut der ruk jaana — `git gc` ke baad bahut purani orphan commits chali bhi ja sakti hain.

### 17. Troubleshooting
Reflog mein bhi SHA na mile? Tab commit shayad kabhi bani hi nahi thi (sirf un-committed change tha) — woh recover nahi hoti. Isliye kaam ko chhote commits mein commit karte raho.

### 18. ✅ Risk & Recovery
> **⚠️ Risk:** `git reflog` khud **bilkul safe** (read-only) hai — kuch change nahi karta. Recovery ke liye jo `git reset --hard <SHA>` chalao woh destructive hai, dhyaan se.
>
> **Recovery (ulta safe tareeka):** `git reset --hard` ke bajaye `git branch rescue <SHA>` use karo — isse khoyi commit ek nayi branch pe bach jaati hai bina current branch chhede.

### 19. Student Practice
- **Easy:** Ek commit karo, `reset --hard HEAD~1` se udao, `git reflog` mein usse dhoondo.
- **Medium:** `git reset --hard <SHA>` se usse wapas lao aur `git log` se confirm karo.
- **Challenging:** `git branch rescue <SHA>` se khoyi commit ko nayi branch pe recover karo (bina main chhede).

### 20. Interview Preparation
- **Q:** `reset --hard` ke baad commit wapas kaise? **A:** `git reflog` se SHA lo, `git reset --hard <SHA>` ya `git branch rescue <SHA>`.
- **Q:** `git log` aur `git reflog` farak? **A:** log = project ki commit history; reflog = **aapke** HEAD ke local movements (reset/checkout/rebase sab).
- **Q:** Reflog clone mein aata hai? **A:** Nahi, local-only.
- **Scenario:** Galat rebase ne branch tod di. **A:** `git reflog` se rebase-se-pehle wala HEAD SHA dhoondo, `git reset --hard <SHA>`.

---

## 🧭 Module 12 — Decision Cheat-Sheet (Kab Kya Use Karein)

```
Mujhe undo karna hai...
│
├─ File ka un-staged change (abhi commit/stage nahi)      → git restore <file>
├─ Galti se stage ki file (content rakhna hai)            → git restore --staged <file>
│
├─ Commit undo, changes STAGED rakhne hain                → git reset --soft HEAD~1
├─ Commit undo, changes MODIFIED (un-staged) rakhne hain  → git reset --mixed HEAD~1
├─ Commit + changes bilkul mitane hain (LOCAL only) 🔴    → git reset --hard HEAD~1
│
├─ Commit SHARED/pushed hai, safely undo chahiye          → git revert <SHA>
├─ Untracked kabaad files delete karni hain 🔴            → git clean -nd  (phir -fd)
│
└─ "Oh no, galti ho gayi, wapas chahiye!"                 → git reflog  (phir reset/branch)
```

---

## 📝 Module 12 — Practice Pack

### A. 5 MCQs
1. `git reset --soft HEAD~1` ke baad changes kahan hote hain?
   - (a) Delete ho jaate hain (b) Working dir mein modified (un-staged) (c) **Staging area mein (staged)** (d) GitHub pe

2. Kaunsi command un-committed working dir changes ko **permanently** delete kar sakti hai?
   - (a) `git reset --soft` (b) `git restore --staged` (c) **`git reset --hard`** (d) `git revert`

3. Shared/pushed buggy commit ko undo karne ka sabse SAFE tarika?
   - (a) `git reset --hard` (b) **`git revert`** (c) `git clean` (d) `git restore`

4. `git clean` kaunsi files hataata hai?
   - (a) Staged files (b) Committed files (c) **Untracked files** (d) Remote files

5. `reset --hard` ke baad khoyi commit recover karne ka tool?
   - (a) `git status` (b) `git clean` (c) **`git reflog`** (d) `git diff`

### B. 3 Command-Based Exercises
1. `style.css` mein bina-staged bura edit ko undo karo (ek command).
2. `git add` ki hui `contact.html` ko content kharab kiye bina un-stage karo.
3. Last commit ko undo karo is tarah ki changes **modified (un-staged)** reh jaayein.

### C. 2 Debugging Questions
1. Student: "Maine `git reset HEAD~1` chalaya, mujhe laga changes delete ho gaye par woh `git status` mein modified dikh rahe hain. Kyun?"
2. Student ne `git clean` chalaya aur error aaya: `refusing to clean`. Isse theek karke pehle preview kaise karein?

### D. 1 Real-World Scenario
Aapne `student-portfolio` mein nav color change karke commit kiya AUR GitHub pe push bhi kar diya. Ab client ne kaha purana color hi chahiye. Team ke 3 aur log is repo pe kaam kar rahe hain. Aap kaunsi command use karoge aur kyun — step by step likho.

### E. 1 Practical Assignment
`student-portfolio` par yeh sequence karo aur har step ka `git log --oneline` + `git status` note karo:
1. `style.css` mein bura edit → `git restore` se undo.
2. Ek "oops" commit karo → `git reset --soft HEAD~1` se undo → better message se re-commit.
3. Ek throwaway commit karo → `git reset --hard HEAD~1` → phir `git reflog` + `git reset --hard <SHA>` se **recover** karo.
Short reflection likho: kaunsi command kab aur kyun.

---

## ✅ Module 12 — ANSWER KEY

### A. MCQ Answers
1. **(c)** Staging area mein (staged). `--soft` sirf HEAD hilaata hai.
2. **(c)** `git reset --hard` — working dir + staging + HEAD teeno reset.
3. **(b)** `git revert` — history safe, shared branch ke liye sahi.
4. **(c)** Untracked files (aur `-x` se ignored bhi).
5. **(c)** `git reflog` — HEAD movements ka record.

### B. Command Exercise Answers
1. `git restore style.css`
2. `git restore --staged contact.html`
3. `git reset --mixed HEAD~1` (ya sirf `git reset HEAD~1`)

### C. Debugging Answers
1. Kyunki `git reset HEAD~1` **mixed (default)** hai — woh commit aur staging reset karta hai par **working directory ko haath nahi lagata**. Isliye changes modified/un-staged dikhte hain (delete nahi hote). Delete chahiye tha to `--hard` lagta (par woh khatarnaak hai).
2. `git clean` safety ke liye force maangta hai. Pehle preview: `git clean -n -d`. List theek lage to delete: `git clean -f -d`.

### D. Scenario Answer
Commit **push/shared** ho chuki hai aur team usko pull kar chuki hogi — isliye `git reset` (history rewrite) nahi karna (sabki history toot jaayegi). Sahi tarika:
1. SHA dhoondo: `git log --oneline` → maan lo `d2c3b40 Change nav color`.
2. Safe undo: `git revert d2c3b40` (ya `--no-edit`) — yeh ek naya "Revert ..." commit banata hai jo change ko ulta kar deta hai, purani history intact rehti hai.
3. Push: `git push`. Ab baaki 3 developers simple `git pull` karenge, koi conflict/breakage nahi.
(`reset --hard` + force push bilkul avoid — team ke liye disaster.)

### E. Assignment — Expected Checkpoints
- Step 1 ke baad: `git status` → `working tree clean`, bura edit gaayab.
- Step 2 ke baad soft reset: `git log` se "oops" commit gaayab, `git status` mein file **staged**; re-commit ke baad better message dikhe.
- Step 3: `--hard` ke baad throwaway commit `git log` se gaayab + working tree clean; `git reflog` mein woh SHA (e.g. `HEAD@{1}`) dikhe; `git reset --hard <SHA>` ke baad commit wapas `git log` mein.
- Reflection mein honi chahiye: restore=file, soft/mixed/hard=commit (touching kitna), reflog=recovery.

---

> **Agli Module:** [Module 13 — Stashing](./module-13-stashing.md) — adhoora kaam ko bina commit kiye side mein rakh ke turant kisi aur kaam pe switch karna.
