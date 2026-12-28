# Module 5 — File Tracking (Level 2: Daily Git Workflow)

> **Is module mein kya sikhenge:** Git files ko kaise track karta hai, `git status` se repo ka haal kaise dekhte hain, files ko staging area mein kaise daalte hain (`git add` ki saari variations), changes ko kaise compare karte hain (`git diff`), aur files ko kaise delete/rename karte hain Git ke tarike se (`git rm`, `git mv`).
>
> **Project continuity:** Pichle Module 4 mein humne `student-portfolio` repo banaya aur `index.html` commit kar diya tha. Ab is module mein hum `style.css` aur `about.html` add karenge, aur staging + diff practice karenge.

---

## Pehle samajh lo: File ki 4 states (Foundation)

Git mein har file 4 mein se kisi ek state mein hoti hai. Yeh samajhna **sabse zaroori** hai, warna aage sab confuse lagega.

```
UNTRACKED        → Nayi file, Git ne ise abhi tak dekha hi nahi (kabhi add nahi hui)
MODIFIED         → Tracked file, lekin last commit ke baad badal gayi
STAGED           → Change ko `git add` se staging area mein daal diya, commit ke liye ready
COMMITTED/UNMODIFIED → Change safely repository mein save ho gaya, ab koi pending change nahi
```

**Teen jagah (Three Trees) yaad rakho:**

```
Working Directory  →  Staging Area (Index)  →  Local Repository (.git)
  (aap yahan edit     (git add isko yahan      (git commit isko yahan
   karte ho)           bhejta hai)              save karta hai)
```

- **Working Directory** = aapka actual folder jahan files dikhti hain.
- **Staging Area (Index)** = ek "waiting room" — jo changes next commit mein jaayenge.
- **Repository** = permanent history (`.git` folder ke andar).

Yeh teen "trees" baar-baar aayenge. Diagram dimaag mein fix kar lo.

---

## COMMAND 1 — `git status`

### 1. Command Name
`git status`

### 2. Command Introduction
`git status` aapko batata hai ki **abhi aapke repo ka kya haal hai** — kaunsi files badli hain, kaunsi staged hain, kaunsi abhi tak untracked hain, aur aap kis branch par ho.

### 3. Why Do We Need This?
Commit karne se pehle aapko pata hona chahiye ki **kya commit hone waala hai**. Bina `git status` dekhe commit karna aise hai jaise aankh band karke gaadi chalana. Yeh sabse zyada use hone waali command hai.

### 4. Real-Life Analogy
Socho aap ghar se bahar nikalne se pehle aaine mein khud ko dekhte ho — "kapde theek hain? baal set hain?". `git status` wahi aaina hai jo commit se pehle dikhata hai ki sab theek hai ya nahi.

### 5. Command Syntax
```
git status
```

### 6. Syntax Breakdown
- `git` → Git program ko call karta hai.
- `status` → sub-command jo current working tree aur staging area ki state report karta hai.
- Koi argument zaroori nahi — yeh hamesha current repo par kaam karta hai.

### 7. Prerequisites
- Aap ek Git repository ke andar hone chahiye (folder mein `.git` maujood ho).
- Module 4 complete — `student-portfolio` initialize ho chuka hai aur `index.html` commit ho chuki hai.

### 8. Before Executing (Before State)
```
student-portfolio/
└── index.html      (committed — Module 4 se)

Git state: working tree clean, branch 'main'
```

### 9. Exact Terminal Command
```bash
cd student-portfolio
git status
```

### 10. Expected Terminal Output
```
On branch main
nothing to commit, working tree clean
```

### 11. After Executing (After State)
Kuch bhi change nahi hua! `git status` ek **read-only** command hai — yeh sirf dikhata hai, kuch modify nahi karta. Repo waise ka waisa hi rehta hai.

### 12. Internal Working
Git teen cheezein compare karta hai:
1. **Last commit (HEAD)** kya tha
2. **Staging area (index)** mein kya hai
3. **Working directory** mein actual files kya hain

In teeno ke farak ko dekh kar Git decide karta hai ki har file kis state mein hai, aur phir report deta hai. Kuch likhta nahi, sirf padhta hai.

### 13. Visual Flow
```
            git status reads all three:

HEAD (commit) ──┐
                ├──► compare ──► report "clean" ya "changes"
Index (staged) ─┤
                │
Working Dir ────┘
```

### 14. Command Variations
| Command | Kya karti hai |
|---------|---------------|
| `git status` | Full detailed output |
| `git status -s` | Short/compact output (agली command dekho) |
| `git status -b` | Branch info ke saath short output |
| `git status --long` | Default detailed format (explicit) |

### 15. Real-World Use Case
Professional developers har 2-3 edit ke baad `git status` chalate hain. Yeh muscle-memory ban jaati hai — commit se pehle, pull se pehle, push se pehle hamesha status check.

### 16. Common Mistakes
- Status dekhe bina `git add .` kar dena aur galti se kuch unwanted file bhi add ho jaana.
- "working tree clean" dekhne ke baad bhi expect karna ki changes committed hain — clean ka matlab hai koi pending change nahi.

### 17. Troubleshooting
- **Error:** `fatal: not a git repository (or any of the parent directories): .git`
  **Fix:** Aap galat folder mein ho. `cd` karke sahi repo mein jao, ya `git init` karo agar naya repo banana hai.

### 18. Best Practices
- Har commit se pehle `git status` chalao.
- Output ko dhyaan se padho — Git khud hi hint deta hai agle steps ke (e.g. "use git add...").

### 19. Student Practice
- **Easy:** `student-portfolio` mein `git status` chalao aur "working tree clean" dekho.
- **Medium:** Ek nayi file `test.txt` banao aur phir `git status` chalao — kya dikhta hai?
- **Challenging:** `test.txt` ko `git add` karo, phir status dekho; phir use `git rm --cached test.txt` se hatao aur dobara status dekho. Difference note karo.

### 20. Interview Preparation
- **Q1:** `git status` kya karti hai? → Working directory aur staging area ki current state report karti hai, kuch modify nahi karti.
- **Q2:** Kya `git status` repo ko change karti hai? → Nahi, yeh read-only hai.
- **Q3:** "Untracked" aur "modified" mein farak? → Untracked = Git ne file kabhi dekhi nahi; modified = tracked file badal gayi commit ke baad.
- **Scenario:** Aapne 5 files edit ki, lekin sirf 2 commit karni hain. Pehla kadam kya? → `git status` chala kar dekho kaunsi-kaunsi badli hain, phir select karke add karo.

### Output Format Block
```
COMMAND:            git status
PURPOSE:            Repo ki current state (changed/staged/untracked files + branch) dikhata hai
WHY:                Commit se pehle pata chale kya commit hoga; sabse zyada use hone waali command
SYNTAX:             git status
SYNTAX BREAKDOWN:   git = program, status = current state report karne wala sub-command
BEFORE STATE:       index.html committed, working tree clean
PRACTICAL DEMO:     cd student-portfolio && git status
EXPECTED OUTPUT:    On branch main / nothing to commit, working tree clean
AFTER STATE:        Koi change nahi (read-only command)
INTERNAL WORKING:   HEAD vs index vs working dir compare karke report deta hai
VARIATIONS:         -s (short), -b (branch), --long (default)
REAL-WORLD USE CASE:Har commit/pull/push se pehle check
COMMON ERRORS:      not a git repository → sahi folder mein jao
BEST PRACTICES:     Har action se pehle status dekho
PRACTICE:           test.txt banao, add karo, status mein changes dekho
INTERVIEW QUESTIONS:Status kya hai, read-only hai kya, untracked vs modified
```

---

## COMMAND 2 — `git status -s` (short status)

### 1. Command Name
`git status -s` (ya `git status --short`)

### 2. Command Introduction
Yeh wahi `git status` hai lekin **chhota, compact format** mein. Ek file = ek line, do-letter codes ke saath.

### 3. Why Do We Need This?
Jab 10-20 files badli ho, full output bahut lamba ho jaata hai. `-s` ek-nazar mein sab dikha deta hai.

### 4. Real-Life Analogy
Full `git status` = detailed report card with teacher comments. `git status -s` = sirf grades ki ek summary list.

### 5. Command Syntax
```
git status -s
```

### 6. Syntax Breakdown
- `-s` → short flag (`--short` ka chhota roop).
- Output mein **do columns** hote hain: left = staging area status, right = working directory status.

### 7. Prerequisites
Repo ke andar hona + kuch changes hona (warna output khaali aayega).

### 8. Before Executing (Before State)
Maan lo humne abhi `style.css` aur `about.html` banayi hain aur `index.html` ko thoda edit kiya hai, aur sirf `style.css` ko `git add` kiya hai:
```
student-portfolio/
├── index.html      (modified, NOT staged)
├── style.css       (new, STAGED)
└── about.html      (new, untracked)
```

### 9. Exact Terminal Command
```bash
git status -s
```

### 10. Expected Terminal Output
```
 M index.html
A  style.css
?? about.html
```

### 11. After Executing (After State)
Kuch change nahi — yeh bhi read-only hai. Sirf compact view mila.

### 12. Internal Working
Do columns ka matlab:
```
XY filename
│└─ Y = Working directory status (abhi disk par file ka haal)
└── X = Staging area (index) status
```
Codes:
- `??` → untracked (dono columns mein question mark)
- `A` → added to staging (new file staged)
- `M` → modified
- ` M` (space phir M) → modified in working dir but NOT staged
- `M ` (M phir space) → modified AND staged
- `MM` → staged change + uske baad aur modify kiya (dono)

### 13. Visual Flow
```
Column X (index) | Column Y (working dir)
       A         |         (space)        → style.css staged
    (space)      |          M             → index.html modified, not staged
       ?         |          ?             → about.html untracked
```

### 14. Command Variations
| Command | Kya karti hai |
|---------|---------------|
| `git status -s` | Short format |
| `git status -sb` | Short + branch line upar |
| `git status --porcelain` | Script/automation ke liye stable machine-readable format |

### 15. Real-World Use Case
Bade projects mein developers `git status -s` prefer karte hain kyunki ek screen mein 30+ files ka haal dikh jaata hai. Scripts mein `--porcelain` use hota hai.

### 16. Common Mistakes
- Do columns ko ulta padh lena — yaad rakho: **left = staged, right = working dir**.
- `??` dekh kar ghabrana — yeh sirf "nayi untracked file" hai, koi error nahi.

### 17. Troubleshooting
- Khaali output aaye to matlab working tree clean hai — koi problem nahi.

### 18. Best Practices
- Jab bahut files ho to `-s` use karo; detail chahiye to plain `git status`.

### 19. Student Practice
- **Easy:** `style.css` aur `about.html` banao, `git status -s` chalao, `??` dekho.
- **Medium:** Sirf `style.css` add karo, dobara `-s` chalao — `A` aur `??` dono dekho.
- **Challenging:** `index.html` edit karo bina add kiye, phir teeno ki combined short status samjhao (` M`, `A `, `??`).

### 20. Interview Preparation
- **Q1:** `git status -s` mein `??` ka matlab? → Untracked file.
- **Q2:** ` M` aur `M ` mein farak? → ` M` = working dir mein modified but not staged; `M ` = staged modification.
- **Q3:** Automation ke liye kaunsa format? → `--porcelain` (stable output).
- **Scenario:** Ek file `MM` dikha rahi hai — iska matlab? → Pehle add kiya, phir usi file ko aur edit kar diya; staged aur unstaged dono changes hain.

### Output Format Block
```
COMMAND:            git status -s
PURPOSE:            Compact ek-line-per-file status with 2-letter codes
WHY:                Bahut files hone par quick overview
SYNTAX:             git status -s
SYNTAX BREAKDOWN:   -s = short; left column = staged, right column = working dir
BEFORE STATE:       style.css staged, index.html modified, about.html untracked
PRACTICAL DEMO:     git status -s
EXPECTED OUTPUT:     M index.html / A  style.css / ?? about.html
AFTER STATE:        Koi change nahi (read-only)
INTERNAL WORKING:   XY format — X=index, Y=working dir; ??=untracked
VARIATIONS:         -sb (branch), --porcelain (scripts)
REAL-WORLD USE CASE:Bade repos mein quick glance
COMMON ERRORS:      Columns ulta padhna
BEST PRACTICES:     Zyada files = -s, detail = plain status
PRACTICE:           Teeno files banao aur codes identify karo
INTERVIEW QUESTIONS:??, M vs M, porcelain
```

---

## COMMAND 3 — `git add <file>`

### 1. Command Name
`git add <file>`

### 2. Command Introduction
`git add` kisi file ke changes ko **staging area** mein daalta hai, taaki woh agle commit mein shaamil ho. Yeh "working directory → staging area" waala kadam hai.

### 3. Why Do We Need This?
Git har change ko apne-aap commit nahi karta. Aap decide karte ho ki **kya-kya** ek commit mein jaayega. `git add` wahi selection karta hai.

### 4. Real-Life Analogy
Online shopping: `git add` = item ko **cart mein daalna**. `git commit` = **order place karna**. Cart mein daalne ka matlab abhi khareeda nahi — bas select kiya.

### 5. Command Syntax
```
git add <file-name>
```

### 6. Syntax Breakdown
- `git add` → stage karne waali command.
- `<file-name>` → kaunsi file stage karni hai (e.g. `style.css`). Multiple files bhi de sakte ho: `git add style.css about.html`.

### 7. Prerequisites
- Repo ke andar hona.
- File working directory mein maujood ho.

### 8. Before Executing (Before State)
```
student-portfolio/
├── index.html   (committed)
└── style.css    (new, untracked — abhi banayi)

git status -s  →  ?? style.css
```

### 9. Exact Terminal Command
```bash
# Pehle file banate hain (macOS/Linux)
echo "body { font-family: sans-serif; }" > style.css

git add style.css
```
> Windows PowerShell mein file banane ke liye: `Set-Content style.css "body { font-family: sans-serif; }"` ya VS Code mein bana lo.

### 10. Expected Terminal Output
```
(no output)
```
> **Note:** `git add` success par **kuch print nahi karta**. Yeh normal hai — "no news is good news". Confirm karne ke liye `git status` chalao.

### 11. After Executing (After State)
```
git status -s  →  A  style.css
```
`style.css` ab **untracked (??)** se **staged (A)** ban gayi. Agle commit mein jaayegi.

### 12. Internal Working
Git file ka content padhta hai, usse ek **blob object** banata hai (content ka snapshot), aur uska reference **index (staging area)** mein add kar deta hai. File ka content ab Git ke object database mein safe hai, index use point karta hai.

### 13. Visual Flow
```
Working Directory          Staging Area (Index)
   style.css      ── git add ──►   style.css
   (untracked)                      (staged, ready for commit)
```

### 14. Command Variations
| Command | Kya karti hai |
|---------|---------------|
| `git add file.txt` | Ek specific file stage |
| `git add .` | Current folder + sub-folders ke changes (nayi + modified) stage |
| `git add -A` | Poore repo ke changes stage (nayi + modified + **deleted**) |
| `git add -u` | Sirf **already tracked** files ke changes (modified + deleted), nayi files nahi |
| `git add -p` | Patch mode — ek file ke andar chunk-by-chunk select karo |

> **`add .` vs `-A` vs `-u` ka poora farak neeche dedicated section mein.**

### 15. Real-World Use Case
Jab aap sirf ek feature complete karte ho, aap us feature ki files hi `git add` karte ho (e.g. `git add login.js login.css`) taaki commit focused rahe.

### 16. Common Mistakes
- `git add` ke baad file ko dobara edit karna aur bhoolna ki woh **naya** change staged nahi hai — dobara `git add` karna padega.
- `git add .` blindly chala dena aur secrets/temp files bhi add kar dena.

### 17. Troubleshooting
- **Error:** `fatal: pathspec 'stlye.css' did not match any files`
  **Fix:** Filename galat spell hua. `ls` se sahi naam check karo.

### 18. Best Practices
- Add karne ke baad `git status` se confirm karo.
- Related changes ko hi ek saath stage karo — chhote, focused commits best hote hain.

### 19. Student Practice
- **Easy:** `style.css` banao aur `git add style.css` karo.
- **Medium:** `style.css` ko add karne ke baad usme ek aur line add karo; `git status` dekho — kya dikhta hai?
- **Challenging:** `about.html` aur `style.css` dono ek hi command mein stage karo.

### 20. Interview Preparation
- **Q1:** `git add` ka kaam? → Working directory ke changes ko staging area mein daalna.
- **Q2:** `git add` output kyun nahi deta? → Success par silent rehta hai; status se confirm karo.
- **Q3:** Add karne ke baad file edit karen to? → Naye change ko dobfrom add karna padega; purana staged snapshot same rehta hai.
- **Scenario:** Aapne `git add style.css` kiya phir file edit ki. `git status` dono `A ` aur ` M` dikhayega — kya commit hoga? → Sirf staged (pehla) snapshot; naya edit alag se add karna padega.

### Output Format Block
```
COMMAND:            git add <file>
PURPOSE:            File ke changes ko staging area mein daalna
WHY:                Commit mein kya jaayega yeh select karne ke liye
SYNTAX:             git add <file-name>
SYNTAX BREAKDOWN:   add = stage karo; <file-name> = kaunsi file
BEFORE STATE:       style.css untracked (??)
PRACTICAL DEMO:     git add style.css
EXPECTED OUTPUT:    (no output)
AFTER STATE:        style.css staged (A)
INTERNAL WORKING:   Content ka blob banta hai + index mein reference add
VARIATIONS:         . , -A , -u , -p
REAL-WORLD USE CASE:Feature-specific files hi stage karna
COMMON ERRORS:      pathspec did not match → spelling check
BEST PRACTICES:     Add ke baad status; focused commits
PRACTICE:           style.css + about.html stage karo
INTERVIEW QUESTIONS:add ka kaam, silent output, re-edit behaviour
```

---

## COMMAND 4 — `git add .`

### 1. Command Name
`git add .`

### 2. Command Introduction
`git add .` **current directory aur uske saare sub-folders** ke changes (nayi + modified files) ko ek saath stage kar deta hai.

### 3. Why Do We Need This?
Jab aapne bahut saari files edit/create ki ho aur sabko stage karna ho, ek-ek karke likhna slow hai. `.` ka matlab "yahan se neeche sab".

### 4. Real-Life Analogy
Cart mein ek-ek item daalne ki bajaye "iss aisle ka sab daal do" bol dena.

### 5. Command Syntax
```
git add .
```

### 6. Syntax Breakdown
- `.` → "current directory" (jahan aap abhi khade ho) aur uske andar sab kuch.
- Yeh current folder se **neeche** ki tarah kaam karta hai; upar (parent) ki files nahi.

### 7. Prerequisites
Repo ke andar hona; current folder sahi ho.

### 8. Before Executing (Before State)
```
student-portfolio/
├── index.html   (modified)
├── style.css    (new, untracked)
└── about.html   (new, untracked)

git status -s →  M index.html / ?? style.css / ?? about.html
```

### 9. Exact Terminal Command
```bash
git add .
```

### 10. Expected Terminal Output
```
(no output)
```

### 11. After Executing (After State)
```
git status -s →  M  index.html / A  style.css / A  about.html
```
Teeno changes staged ho gaye.

### 12. Internal Working
Git current directory se recursively har changed/new file ko dhoondta hai aur sabko index mein add kar deta hai — jaise aapne har file alag-alag `git add` ki ho.

### 13. Visual Flow
```
Working Dir (current folder & below)
  index.html (M), style.css (??), about.html (??)
                 │
             git add .
                 ▼
Staging Area: index.html, style.css, about.html  (sab staged)
```

### 14. Command Variations
Neeche dedicated comparison section dekho — `add .` vs `-A` vs `-u`.

### 15. Real-World Use Case
Chhote projects ya jab aapko pata ho ki saare changes commit karne hain, developers `git add .` use karte hain. Lekin `.gitignore` sahi hona chahiye (Module 7).

### 16. Common Mistakes
- **Sabse badi galti:** bina `.gitignore` ke `git add .` — isse `node_modules/`, `.env` jaisi unwanted files bhi stage ho jaati hain.
- Sochna ki `.` deleted files ko bhi handle karta hai (modern Git mein karta hai; purane Git <2.0 mein nahi — aage clear karenge).

### 17. Troubleshooting
- Agar koi file galti se add ho gayi: `git restore --staged <file>` (Module 12) se unstage karo.

### 18. Best Practices
- `git add .` se pehle **hamesha** `git status` dekho.
- `.gitignore` pehle set karo (Module 7).

### 19. Student Practice
- **Easy:** Teeno files ko `git add .` se ek saath stage karo.
- **Medium:** Ek sub-folder `assets/` banao usme ek file rakho, root se `git add .` chalao — kya woh bhi staged hui?
- **Challenging:** Ek file delete karke `git add .` chalao — kya deletion staged hui? (Modern Git mein haan.)

### 20. Interview Preparation
- **Q1:** `git add .` kaunsi files leta hai? → Current folder & below ki nayi + modified (modern Git mein deleted bhi).
- **Q2:** `.` ka scope? → Current directory se neeche; parent folders nahi.
- **Q3:** `add .` ka sabse bada risk? → Unwanted files (secrets, build artifacts) accidentally stage ho jaana.
- **Scenario:** Root se `git add .` chalaya lekin ek file add nahi hui — kyun? → Woh `.gitignore` mein hogi.

### Output Format Block
```
COMMAND:            git add .
PURPOSE:            Current folder + sub-folders ke saare changes stage karna
WHY:                Bahut files ek saath stage karne ke liye
SYNTAX:             git add .
SYNTAX BREAKDOWN:   . = current directory aur uske neeche sab
BEFORE STATE:       index.html (M), style.css (??), about.html (??)
PRACTICAL DEMO:     git add .
EXPECTED OUTPUT:    (no output)
AFTER STATE:        Teeno staged
INTERNAL WORKING:   Recursively har change ko index mein add
VARIATIONS:         -A , -u (comparison section dekho)
REAL-WORLD USE CASE:Saare changes commit karne par (gitignore ke saath)
COMMON ERRORS:      Bina gitignore secrets stage ho jaana
BEST PRACTICES:     Pehle status, pehle gitignore
PRACTICE:           Teeno + sub-folder file stage karo
INTERVIEW QUESTIONS:scope, deleted files, risk
```

---

## ⭐ KEY CONCEPT — `git add .` vs `git add -A` vs `git add -u`

Yeh teeno confuse karte hain. Ek table mein poora farak:

| | `git add .` | `git add -A` | `git add -u` |
|---|---|---|---|
| **Nayi (untracked) files** | ✅ Haan | ✅ Haan | ❌ Nahi |
| **Modified (tracked) files** | ✅ Haan | ✅ Haan | ✅ Haan |
| **Deleted files** | ✅ Haan (modern Git) | ✅ Haan | ✅ Haan |
| **Scope (kahan tak)** | Current folder se **neeche** | **Poora repo** (kahin se bhi chalao) | **Poora repo** (tracked files) |

**Aasaan yaad rakhne ka tarika:**
- `-A` = **All** (sab kuch, poore repo mein — nayi + modified + deleted).
- `-u` = **Update** (sirf jo files Git pehle se jaanta hai — tracked — unke modified/deleted. Nayi files chhod deta hai).
- `.` = **"yahan se neeche"** — `-A` jaisa hi, lekin **location-based** (current path tak limited).

**Practical difference ka example:**

Maan lo structure yeh hai aur aap `src/` ke andar khade ho:
```
student-portfolio/
├── README.md     (modified)      ← root mein
└── src/
    ├── app.js    (modified, tracked)
    ├── new.js    (new, untracked)
    └── old.js    (deleted)
```

`src/` folder ke andar se chalane par:

| Command | README.md | app.js | new.js | old.js (deleted) |
|---------|-----------|--------|--------|------------------|
| `git add .` | ❌ (scope bahar) | ✅ | ✅ | ✅ |
| `git add -A` | ✅ | ✅ | ✅ | ✅ |
| `git add -u` | ✅ | ✅ | ❌ (untracked) | ✅ |

> **Important history note:** Git 2.0 se pehle `git add .` deleted files ko stage **nahi** karta tha, aur `git add -A` ka behaviour bhi thoda alag tha. **Modern Git (2.x)** mein `git add .` deleted files ko bhi leta hai (us path ke andar). Isliye version matter karta hai — aajkal jyadातar systems 2.x par hain.

**Bottom line:**
- Poora repo, sab kuch → `git add -A`
- Sirf pehle se tracked files update → `git add -u`
- Current folder se neeche sab → `git add .`

---

## COMMAND 5 — `git add -A`

### 1-6 (Short, kyunki concept upar cover ho gaya)
**Command:** `git add -A` (ya `git add --all`)
**Purpose:** Poore repository ke **saare** changes stage karna — nayi + modified + deleted — chahe aap kisi bhi sub-folder mein ho.
**Why:** Guarantee ke saath "sab kuch next commit mein" — location ki tension nahi.
**Analogy:** Poore ghar ki safai ki list banana, chahe aap kisi bhi kamre mein khade ho.
**Syntax:** `git add -A`
**Breakdown:** `-A` = `--all`, repo-wide scope.

### 7. Prerequisites
Repo ke andar hona.

### 8. Before Executing
```
student-portfolio/
├── index.html   (modified)
├── style.css    (new)
└── old.txt      (deleted — pehle committed thi, ab disk se hata di)
```

### 9. Exact Terminal Command
```bash
git add -A
```

### 10. Expected Terminal Output
```
(no output)
```

### 11. After Executing
`index.html` (M), `style.css` (A), aur `old.txt` ka **deletion** (D) — teeno staged.

### 12. Internal Working
Git poore work-tree ko scan karta hai HEAD ke against, har farak (add/modify/delete) ko index mein reflect kar deta hai.

### 13. Visual Flow
```
Entire repo scanned → nayi, modified, deleted — sab index mein
```

### 14. Variations
`git add --all` = `git add -A` (same). `git add -A .` = scope ko current path tak limit (edge case).

### 15. Real-World Use Case
"Commit everything I did across the project" — CI scripts aur full-feature commits mein common.

### 16. Common Mistakes
Deleted file commit karne ka matlab nahi samajhna — `-A` deletion ko bhi record karta hai, matlab commit ke baad woh history se intentionally hat jaayegi.

### 17. Troubleshooting
Galti se delete staged? → `git restore --staged old.txt` phir `git restore old.txt` (file wapas).

### 18. Best Practices
`.gitignore` sahi ho (warna `-A` sab utha lega).

### 19. Student Practice
- **Easy:** `git add -A` chalao jab 2 nayi files ho.
- **Medium:** Ek tracked file delete karke `-A` chalao, status mein `D` dekho.
- **Challenging:** Sub-folder mein jaake `-A` chalao aur verify karo root ki file bhi stage hui.

### 20. Interview Preparation
- **Q1:** `-A` vs `.`? → `-A` repo-wide, `.` current path tak.
- **Q2:** Kya `-A` deleted files leta hai? → Haan.
- **Scenario:** Aap deep sub-folder mein ho par poora repo stage karna hai → `git add -A`.

### Output Format Block
```
COMMAND:            git add -A
PURPOSE:            Poore repo ke nayi+modified+deleted changes stage
WHY:                Location se independent, sab kuch
SYNTAX:             git add -A
SYNTAX BREAKDOWN:   -A = --all, repo-wide
BEFORE STATE:       modified + new + deleted files
PRACTICAL DEMO:     git add -A
EXPECTED OUTPUT:    (no output)
AFTER STATE:        Sab changes staged (incl. D)
INTERNAL WORKING:   Poora work-tree HEAD se compare
VARIATIONS:         --all (same), -A . (scoped)
REAL-WORLD USE CASE:Full-feature / CI commits
COMMON ERRORS:      Deletion ka matlab miss karna
BEST PRACTICES:     gitignore pehle
PRACTICE:           delete + -A, sub-folder test
INTERVIEW QUESTIONS:-A vs ., deleted files
```

---

## COMMAND 6 — `git add -p` (patch mode)

### 1. Command Name
`git add -p` (`--patch`)

### 2. Command Introduction
`git add -p` aapko ek file ke **andar ke alag-alag hisse (hunks)** ko select karke stage karne deta hai — poori file nahi, sirf chune hue changes.

### 3. Why Do We Need This?
Ek file mein aksar do alag kaam ki changes mix ho jaati hain. `-p` se aap sirf ek logical change stage karke clean commit bana sakte ho.

### 4. Real-Life Analogy
Ek plate mein sabzi + dal + rice — aap sirf dal chahte ho. `-p` aapko plate mein se ek-ek cheez choose karne deta hai.

### 5. Command Syntax
```
git add -p [file]
```

### 6. Syntax Breakdown
- `-p` → patch mode, interactive.
- Git har "hunk" (changes ka block) dikha kar poochta hai: stage karun ya nahi?

### 7. Prerequisites
File tracked ho aur usme multiple changes ho (nayi untracked file ke liye `-p` seedha kaam nahi karta — pehle `git add -N` chahiye).

### 8. Before Executing
```
style.css mein 2 alag changes:
  1. body ka font badla
  2. ek nayi .btn class add ki
Dono ek saath nahi, sirf #1 commit karna hai.
```

### 9. Exact Terminal Command
```bash
git add -p style.css
```

### 10. Expected Terminal Output (interactive — illustrative)
```
diff --git a/style.css b/style.css
@@ -1,2 +1,2 @@
-body { font-family: Arial; }
+body { font-family: 'Inter', sans-serif; }
(1/2) Stage this hunk [y,n,q,a,d,s,e,?]?
```
Aap `y` (yes) ya `n` (no) type karte ho har hunk ke liye.

### 11. After Executing
Sirf `y` kiye hue hunks staged; baaki working directory mein hi reh jaate hain.

### 12. Internal Working
Git diff ko chhote hunks mein toड़ता hai aur sirf selected hunks ko index mein apply karta hai — baaki unstaged rehte hain.

### 13. Interactive keys
```
y = yes, is hunk ko stage karo
n = no, skip
s = split — hunk ko aur chhote tukdo mein todo
q = quit
a = is file ke saare baaki hunks stage
? = help
```

### 14. Command Variations
`git add -i` → full interactive menu. `git commit -p` → patch-level staging + commit ek saath.

### 15. Real-World Use Case
Senior developers `-p` se "atomic commits" banate hain — ek commit = ek logical change, chahe woh ek hi file ki do-tihaai hi kyun na ho.

### 16. Common Mistakes
Hunk ko bina padhe `y` daba dena. Dhyaan se diff padho.

### 17. Troubleshooting
Galat hunk stage ho gaya? → `git restore --staged style.css` se poori file unstage karke dobara `-p` karo.

### 18. Best Practices
Clean, reviewable commits ke liye `-p` seekho — interviews aur real teams mein respect milta hai.

### 19. Student Practice
- **Easy:** `style.css` mein 2 changes karke `git add -p` try karo, ek `y` ek `n`.
- **Medium:** `s` (split) use karke ek hunk todo.
- **Challenging:** `-p` se sirf ek change stage karke commit karo, phir doosra change alag commit mein.

### 20. Interview Preparation
- **Q1:** `git add -p` kyun? → Ek file ke selective changes stage karke clean commits banane ke liye.
- **Q2:** `s` key? → Hunk ko chhote tukdo mein split.
- **Scenario:** Ek file mein bug-fix + unrelated formatting — dono alag commit chahiye → `git add -p` se bug-fix hunk hi stage karo.

### Output Format Block
```
COMMAND:            git add -p
PURPOSE:            File ke andar ke selected hunks stage karna
WHY:                Clean, atomic commits
SYNTAX:             git add -p [file]
SYNTAX BREAKDOWN:   -p = patch mode, interactive hunk selection
BEFORE STATE:       Ek file mein 2 mix changes
PRACTICAL DEMO:     git add -p style.css
EXPECTED OUTPUT:    hunk diff + [y,n,q,a,d,s,e,?] prompt
AFTER STATE:        Sirf selected hunks staged
INTERNAL WORKING:   Diff ko hunks mein todkar selected apply
VARIATIONS:         -i (interactive), commit -p
REAL-WORLD USE CASE:Atomic commits by senior devs
COMMON ERRORS:      Bina padhe y dabana
BEST PRACTICES:     Diff dhyaan se padho
PRACTICE:           y/n, split, selective commit
INTERVIEW QUESTIONS:kyun, s key, mixed changes scenario
```

---

## COMMAND 7 — `git diff`

### 1. Command Name
`git diff`

### 2. Command Introduction
`git diff` dikhata hai ki **working directory** mein kya badla hai jo **abhi staged nahi** hua — line-by-line, kya add hua (+) kya hata (–).

### 3. Why Do We Need This?
Add/commit se pehle exactly dekhna ki aapne kya change kiya. Blind commit se bachata hai.

### 4. Real-Life Analogy
Document ka "track changes" view — green add, red delete.

### 5. Command Syntax
```
git diff [file]
```

### 6. Syntax Breakdown
- Argument ke bina → saari unstaged changes.
- File do → sirf us file ka diff.
- Default comparison: **working directory vs staging area (index)**.

### 7. Prerequisites
Tracked file mein unstaged change hona.

### 8. Before Executing
```
index.html already committed. Ab usme ek <h1> line add ki, abhi add nahi kiya.
git status -s →  M index.html
```

### 9. Exact Terminal Command
```bash
git diff
```

### 10. Expected Terminal Output (illustrative)
```
diff --git a/index.html b/index.html
index 1a2b3c4..5d6e7f8 100644
--- a/index.html
+++ b/index.html
@@ -5,6 +5,7 @@
   <body>
+    <h1>Welcome to my Portfolio</h1>
     <p>Hello</p>
   </body>
```
Lines:
- `--- a/` = purana version, `+++ b/` = naya version.
- `@@ -5,6 +5,7 @@` = kahan change hua (line numbers).
- `+` line = added, `-` line = removed.

### 11. After Executing
Kuch change nahi — read-only.

### 12. Internal Working
Git working directory ki file aur index (staged) version ko compare karta hai, difference ko unified diff format mein dikhata hai. **Staged changes isme nahi dikhti** (uske liye `--staged`).

### 13. Visual Flow
```
git diff            →  Working Dir vs Index (staged)   [unstaged changes]
git diff --staged   →  Index vs HEAD (last commit)     [staged changes]
```

### 14. Command Variations
| Command | Kya dikhata hai |
|---------|-----------------|
| `git diff` | Unstaged changes (working vs index) |
| `git diff --staged` / `--cached` | Staged changes (index vs HEAD) |
| `git diff HEAD` | Working + staged dono (sab vs last commit) |
| `git diff <commit1> <commit2>` | Do commits ke beech |
| `git diff --stat` | Sirf summary (kitni lines badli) |

### 15. Real-World Use Case
Code review se pehle developers `git diff` se apna kaam dobara padhte hain — "kya galti se kuch extra to nahi reh gaya".

### 16. Common Mistakes
- Add karne ke baad `git diff` chala kar confuse hona ki "khaali kyun?" — kyunki ab change staged hai, `--staged` dekho.

### 17. Troubleshooting
- Output bahut lamba → `q` dabao bahar aane ke liye (Git pager use karta hai).

### 18. Best Practices
Har add se pehle `git diff`; har commit se pehle `git diff --staged`.

### 19. Student Practice
- **Easy:** `index.html` edit karo (bina add), `git diff` dekho.
- **Medium:** Us change ko add karo, phir `git diff` chalao — khaali kyun?
- **Challenging:** `git diff HEAD` se staged + unstaged dono ek saath dekho.

### 20. Interview Preparation
- **Q1:** `git diff` default kya compare karta hai? → Working dir vs index (unstaged).
- **Q2:** Add ke baad `git diff` khaali kyun? → Change ab staged hai; `--staged` use karo.
- **Q3:** `+` aur `-` ka matlab? → Added / removed lines.
- **Scenario:** Push se pehle confirm karna ki kya commit hua → `git diff --staged` (commit se pehle) ya `git show` (commit ke baad).

### Output Format Block
```
COMMAND:            git diff
PURPOSE:            Unstaged changes (working vs index) line-by-line dikhana
WHY:                Add/commit se pehle changes verify
SYNTAX:             git diff [file]
SYNTAX BREAKDOWN:   no arg = sab unstaged; file = us file ka; default working vs index
BEFORE STATE:       index.html modified, not staged
PRACTICAL DEMO:     git diff
EXPECTED OUTPUT:    unified diff with +/- lines (illustrative)
AFTER STATE:        Koi change nahi (read-only)
INTERNAL WORKING:   Working file vs staged version compare
VARIATIONS:         --staged, HEAD, commit..commit, --stat
REAL-WORLD USE CASE:Self code-review
COMMON ERRORS:      Add ke baad khaali diff se confuse
BEST PRACTICES:     add se pehle diff
PRACTICE:           edit→diff, add→diff, diff HEAD
INTERVIEW QUESTIONS:default compare, empty after add, +/- meaning
```

---

## COMMAND 8 — `git diff --staged`

### Quick 20-step (concept diff se related)
**Command:** `git diff --staged` (alias: `git diff --cached`)
**Purpose:** Jo changes **staged** hain (index) unko **last commit (HEAD)** se compare karke dikhata hai — yaani "agar abhi commit karun to kya jaayega".
**Why:** Commit karne se theek pehle final verification.
**Analogy:** Order place karne se pehle cart ka final review.
**Syntax:** `git diff --staged [file]`
**Breakdown:** `--staged` = index vs HEAD compare (`--cached` bilkul same).

**Before State:** `style.css` staged hai (abhi `git add style.css` kiya).
**Practical Demo:**
```bash
git add style.css
git diff --staged
```
**Expected Output (illustrative):**
```
diff --git a/style.css b/style.css
new file mode 100644
index 0000000..9a8b7c6
--- /dev/null
+++ b/style.css
@@ -0,0 +1,3 @@
+body {
+  font-family: sans-serif;
+}
```
`--- /dev/null` + `new file mode` = yeh bilkul nayi file hai.

**After State:** Koi change nahi (read-only).
**Internal Working:** Index ko HEAD commit ke tree se compare karta hai.
**Variations:** `--cached` (identical), `git diff HEAD` (staged+unstaged dono).
**Real-World Use Case:** Commit message likhne se theek pehle "yeh sahi changes hi ja rahe hain na?".
**Common Errors:** `git diff` (bina --staged) chala kar khaali dekhna, jabki change staged hai.
**Best Practices:** Har commit se pehle `git diff --staged`.
**Practice:** (E) style.css add karke `--staged` dekho. (M) `git diff` vs `git diff --staged` ka farak dekho. (C) Ek file ka aadha staged aadha unstaged karke dono diffs compare karo.
**Interview:** `--staged` vs plain diff? → Staged (vs HEAD) vs unstaged (vs index). `--cached` kya hai? → `--staged` ka purana alias, same kaam.

### Output Format Block
```
COMMAND:            git diff --staged
PURPOSE:            Staged changes ko HEAD se compare (commit mein kya jaayega)
WHY:                Commit se theek pehle verification
SYNTAX:             git diff --staged [file]
SYNTAX BREAKDOWN:   --staged = index vs HEAD; --cached same
BEFORE STATE:       style.css staged
PRACTICAL DEMO:     git add style.css && git diff --staged
EXPECTED OUTPUT:    new file diff with +lines (illustrative)
AFTER STATE:        Koi change nahi (read-only)
INTERNAL WORKING:   Index tree vs HEAD tree compare
VARIATIONS:         --cached (same), diff HEAD (both)
REAL-WORLD USE CASE:Final pre-commit check
COMMON ERRORS:      plain diff dekh kar khaali samajhna
BEST PRACTICES:     Har commit se pehle --staged
PRACTICE:           --staged vs diff farak
INTERVIEW QUESTIONS:--staged vs diff, --cached
```

---

## COMMAND 9 — `git rm`

### 1. Command Name
`git rm <file>`

### 2. Command Introduction
`git rm` ek tracked file ko **disk se bhi hataata hai AUR us deletion ko staging area mein bhi record** kar deta hai — ek saath dono kaam.

### 3. Why Do We Need This?
Agar aap bas OS se file delete karo (e.g. drag to trash), to Git ko woh "modified/deleted" dikhega lekin deletion staged nahi hoga. `git rm` dono kaam ek command mein kar deta hai.

### 4. Real-Life Analogy
Library se kitaab hataana: shelf se bhi nikaalo (disk) aur register mein bhi likho ki "yeh kitaab ab nahi hai" (staging). `git rm` dono karta hai.

### 5. Command Syntax
```
git rm <file-name>
```

### 6. Syntax Breakdown
- `rm` → remove.
- `<file-name>` → kaunsi file hataani hai.
- Deletion automatically staged ho jaati hai.

### 7. Prerequisites
File tracked ho (pehle commit ho chuki ho) aur working tree clean ho (warna `-f` chahiye).

### 8. Before Executing
```
student-portfolio/
├── index.html
└── temp.html   (committed, ab zaroorat nahi)
```

### 9. Exact Terminal Command
```bash
git rm temp.html
```

### 10. Expected Terminal Output
```
rm 'temp.html'
```

### 11. After Executing
`temp.html` disk se gayab + deletion staged. `git status -s` → `D  temp.html`. Ab commit karoge to file history mein "deleted" record ho jaayegi.

### 12. Internal Working
Git file ko working directory se delete karta hai aur index se uski entry hata deta hai (deletion ko stage karta hai). Next commit is deletion ko record karega.

### 13. Visual Flow
```
git rm temp.html
   ├── disk se delete
   └── index se entry remove (deletion staged)
         ▼
   git commit → history mein "deleted temp.html"
```

### 14. Command Variations
| Command | Kya karti hai |
|---------|---------------|
| `git rm file` | Disk + index dono se hataao |
| `git rm --cached file` | **Sirf index se** hataao, disk par file reh jaaye (Module 7 mein deep) |
| `git rm -f file` | Force — modified/staged file bhi hataao |
| `git rm -r folder/` | Recursive — poora folder |

### 15. Real-World Use Case
Jab koi file ab project ka hissa nahi (purana config, dummy file), `git rm` se clean tarike se hataate hain.

### 16. Common Mistakes
- OS delete (trash) karke `git rm` ka kaam bhool jaana — phir alag se deletion stage karna padta hai.
- `--cached` aur bina `--cached` ko confuse karna (ek disk par rakhta hai, doosra nahi).

### 17. Troubleshooting
- **Error:** `error: the following file has staged content... (use --cached to keep the file, or -f to force removal)`
  **Fix:** Agar file par uncommitted changes hain, soch-samajh kar `-f` (hata do) ya `--cached` (disk par rakho) use karo.
- Galti se `git rm` kar diya? → `git restore --staged temp.html && git restore temp.html` (agar commit nahi kiya).

### 18. Best Practices
- Important file par `git rm` se pehle confirm karo ki commit ho chuki hai (recover ho sake).
- Secrets/large files ko repo se nikaalne ke liye `git rm --cached` (Module 7).

### 19. Student Practice
- **Easy:** Ek dummy `temp.html` commit karke `git rm temp.html` karo.
- **Medium:** `git rm` ke baad `git status` dekho — `D` samjho.
- **Challenging:** `git rm --cached temp.html` karke dekho file disk par bachi rehti hai par untracked ban jaati hai.

### 20. Interview Preparation
- **Q1:** `git rm` vs normal delete? → `git rm` disk + staging dono handle karta hai; normal delete sirf disk.
- **Q2:** `git rm --cached` kya karta hai? → File ko tracking se hataata hai par disk par rakhta hai.
- **Q3:** Deletion commit hone ke baad file wapas kaise? → `git checkout <commit> -- file` ya `git restore --source=<commit> file`.
- **Scenario:** Galti se secret file commit ho gayi, repo se hatana hai par local par chahiye → `git rm --cached secret.env` phir `.gitignore` mein add.

### Output Format Block
```
COMMAND:            git rm <file>
PURPOSE:            Tracked file ko disk + index dono se hataana (deletion staged)
WHY:                Clean tarike se file remove karna
SYNTAX:             git rm <file-name>
SYNTAX BREAKDOWN:   rm = remove; deletion auto-staged
BEFORE STATE:       temp.html committed
PRACTICAL DEMO:     git rm temp.html
EXPECTED OUTPUT:    rm 'temp.html'
AFTER STATE:        File gayab, D staged
INTERNAL WORKING:   Disk se delete + index entry remove
VARIATIONS:         --cached, -f, -r
REAL-WORLD USE CASE:Purani files clean karna
COMMON ERRORS:      staged content error → -f ya --cached
BEST PRACTICES:     Pehle commit confirm; secrets ke liye --cached
PRACTICE:           rm, status D, --cached test
INTERVIEW QUESTIONS:rm vs delete, --cached, recovery
```

---

## COMMAND 10 — `git mv`

### 1. Command Name
`git mv <old> <new>`

### 2. Command Introduction
`git mv` ek file ko **rename ya move** karta hai aur yeh change **ek hi step mein stage** bhi kar deta hai.

### 3. Why Do We Need This?
File ko manually rename karo to Git ise "ek purani file delete + ek nayi file create" ki tarah dekhta hai (do steps stage karne padte). `git mv` seedha clean rename record karta hai.

### 4. Real-Life Analogy
File ka naam badalna + register mein turant update — `git mv` dono ek saath.

### 5. Command Syntax
```
git mv <old-name> <new-name>
```

### 6. Syntax Breakdown
- `mv` → move/rename.
- `<old-name>` → current naam, `<new-name>` → naya naam (ya naya path for move).

### 7. Prerequisites
Old file tracked ho; new name pehle se exist na kare (warna overwrite).

### 8. Before Executing
```
student-portfolio/
├── index.html
└── about.html   (committed)   ← ise 'about-me.html' karna hai
```

### 9. Exact Terminal Command
```bash
git mv about.html about-me.html
```

### 10. Expected Terminal Output
```
(no output)
```

### 11. After Executing
`about.html` ab `about-me.html` ban gayi, aur rename **staged** ho gaya. `git status -s`:
```
R  about.html -> about-me.html
```
`R` = renamed.

### 12. Internal Working
`git mv` andar-andar teen kaam karta hai: (1) file ko disk par rename, (2) purani entry index se hataao, (3) nayi entry index mein daalo. Isliye seedha staged dikhta hai. Git content same dekh kar ise "rename" samajh leta hai.

### 13. Visual Flow
```
git mv about.html about-me.html
   ├── disk par rename
   ├── index se about.html hataao
   └── index mein about-me.html daalo   → staged as R (rename)
```

### 14. Command Variations
| Command | Kya karti hai |
|---------|---------------|
| `git mv old new` | Rename / move + stage |
| `git mv file folder/` | File ko folder mein move |
| `git mv -f old new` | Force (agar new pehle se hai to overwrite) |

> **Note:** `git mv old new` barabar hai inke: `mv old new` + `git rm old` + `git add new`. Bas ek command mein.

### 15. Real-World Use Case
Refactoring ke dauran files reorganize karte waqt (e.g. `utils.js` ko `src/helpers/utils.js` mein move) `git mv` history clean rakhta hai.

### 16. Common Mistakes
- OS se rename karke `git mv` ka faida kho dena — phir Git do alag changes (delete+add) dikhata hai.
- `new-name` galti se existing file ka hona (data loss) — `-f` ke bina Git rok dega.

### 17. Troubleshooting
- **Error:** `fatal: destination exists, source=..., destination=...`
  **Fix:** Target file pehle se hai — naam badlo ya soch-samajh kar `-f`.
- **Error:** `fatal: not under version control, source=...`
  **Fix:** Source file tracked nahi — pehle `git add` karo.

### 18. Best Practices
- Rename/move ke liye hamesha `git mv` (manual rename se bachao).
- Rename ko alag commit mein rakho taaki history padhne mein aasaan ho.

### 19. Student Practice
- **Easy:** `about.html` ko `git mv` se `about-me.html` banao.
- **Medium:** `git status -s` mein `R` symbol dekho.
- **Challenging:** Ek `assets/` folder banao aur `style.css` ko `git mv style.css assets/style.css` se move karo.

### 20. Interview Preparation
- **Q1:** `git mv` vs manual rename? → `git mv` rename ko ek step mein stage karta hai + clean "R" history.
- **Q2:** Git rename kaise detect karta hai? → Content same hone par similarity se; `git mv` ise explicitly record karta hai.
- **Q3:** `git mv` internally kya hai? → `mv` + `git rm old` + `git add new`.
- **Scenario:** Poore folder ka naam badalna hai → files ko `git mv` se naye folder mein move karo (ya `git mv oldfolder newfolder`).

### Output Format Block
```
COMMAND:            git mv <old> <new>
PURPOSE:            File rename/move + ek step mein stage
WHY:                Manual rename se bachao, clean history
SYNTAX:             git mv <old-name> <new-name>
SYNTAX BREAKDOWN:   mv = move/rename; old→new
BEFORE STATE:       about.html committed
PRACTICAL DEMO:     git mv about.html about-me.html
EXPECTED OUTPUT:    (no output)
AFTER STATE:        Renamed + staged (R)
INTERNAL WORKING:   disk rename + index remove old + add new
VARIATIONS:         folder move, -f force
REAL-WORLD USE CASE:Refactoring / reorganizing files
COMMON ERRORS:      destination exists, not under version control
BEST PRACTICES:     Hamesha git mv; rename alag commit
PRACTICE:           rename, R symbol, folder move
INTERVIEW QUESTIONS:vs manual, rename detect, internals
```

---

# 🧪 Module 5 — Practice Pack

## A) 5 MCQs
1. `git status -s` mein `??` ka matlab kya hai?
   a) Modified file  b) Staged file  c) Untracked file  d) Deleted file

2. `git add -u` kaunsi files stage karta hai?
   a) Sirf nayi files  b) Sirf tracked (modified+deleted) files  c) Sab kuch poore repo mein  d) Kuch bhi nahi

3. `git diff` (bina flag) kya compare karta hai?
   a) Index vs HEAD  b) Working dir vs index  c) Do commits  d) HEAD vs remote

4. `git rm --cached file.txt` ka result?
   a) File disk + index dono se delete  b) File sirf index se hatti hai, disk par rehti hai  c) File rename hoti hai  d) Kuch nahi hota

5. `git mv old.html new.html` ke baad `git status -s` mein kaunsa symbol?
   a) `M`  b) `D`  c) `R`  d) `A`

## B) 3 Command-Based Exercises
1. `student-portfolio` mein `style.css` aur `about.html` banao, dono ko ek hi `git add` command se stage karo (ek command mein dono naam).
2. `index.html` edit karo, `git diff` se unstaged change dekho, phir stage karke `git diff --staged` se verify karo.
3. `about.html` ko `git mv` se `about-me.html` rename karo aur `git status -s` se `R` confirm karo.

## C) 2 Debugging Questions
1. Student bolta hai: "Maine `git add style.css` kiya, phir file edit ki, ab `git diff` kuch dikha raha hai aur `git status` dono `A ` aur ` M` dikha raha hai. Kya galti hai?" — Samjhao kya ho raha hai aur fix.
2. Student ne terminal se `rm temp.html` (OS delete) kiya aur bola "Git mein delete ho gaya". `git status` kya dikhayega aur deletion ko properly record karne ke liye kya karna chahiye?

## D) 1 Real-World Scenario
Aap ek portfolio bana rahe ho. Aapne ek hi session mein teen kaam kiye: (1) `index.html` ka title badla, (2) naya `style.css` banaya, (3) ek purani `draft.html` delete karni hai. Aap chahte ho **sirf** title change aur `style.css` ab commit ho, lekin `draft.html` ki deletion abhi NAHI. Kaunsi commands use karoge aur kis order mein? (Hint: selective `git add`, `git rm` abhi na karo.)

## E) 1 Practical Assignment
`student-portfolio` repo mein:
1. `style.css` aur `about.html` banao.
2. `git status` aur `git status -s` dono chalakar output note karo.
3. Pehle sirf `style.css` stage karo, `git diff --staged` se dekho.
4. Phir `git add .` se baaki stage karo.
5. Ek screenshot/notes file mein likho: har command ke pehle aur baad status kya tha.
(Commit agle module mein karenge — abhi sirf staging practice.)

---

## ✅ Module 5 — Answer Key

**MCQs:** 1-c · 2-b · 3-b · 4-b · 5-c

**Command Exercises:**
1. `git add style.css about.html`
2. `git diff` → fir `git add index.html` → `git diff --staged`
3. `git mv about.html about-me.html` → `git status -s` → `R  about.html -> about-me.html`

**Debugging:**
1. `git add` ne file ka **us waqt ka snapshot** stage kiya. Uske baad ki edit ek **naya unstaged change** hai. Isliye `A ` (staged version) + ` M` (naya unstaged) dono dikhte hain. Fix: naya change bhi commit mein chahiye to dobara `git add style.css` karo.
2. OS `rm` ne file disk se hataai par **deletion staged nahi** hui. `git status` dikhayega: ` D temp.html` (deleted, not staged). Properly record karne ke liye: `git rm temp.html` (ya `git add temp.html` / `git add -A`) phir commit.

**Scenario (model answer):**
`git add index.html style.css` sirf yeh do stage karo. `draft.html` ko abhi `git rm` **mat** karo — use baad ke liye chhod do. Phir `git diff --staged` se confirm, phir commit (Module 6). `draft.html` untouched rahegi.

**Assignment:** Evaluation checklist — (1) dono files bani, (2) status/`-s` output sahi note hua (`??` untracked), (3) `style.css` ke liye `A`, `--staged` mein new-file diff dikha, (4) `git add .` ke baad baaki `A`, (5) before/after notes complete.

---

> **Next Module (6):** Ab jab staging samajh aa gaya, Module 6 mein in staged changes ko `git commit` se permanently save karenge, commit messages ka sahi tarika seekhenge, aur `git log` se history dekhenge.
