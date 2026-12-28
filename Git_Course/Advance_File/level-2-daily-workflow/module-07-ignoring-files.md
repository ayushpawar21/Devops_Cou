# Module 7 — Ignoring Files (Level 2: Daily Git Workflow)

> **Is module mein kya sikhenge:** Kuch files/folders ko Git se jaan-boojh kar kaise ignore karte hain `.gitignore` se (patterns, folders jaise `node_modules/`, secret files jaise `.env`, log files jaise `*.log`), `git check-ignore` se kaise verify karte hain ki koi file ignore ho rahi hai ya nahi, aur ek **already tracked** file ko tracking se kaise hataate hain par disk par rakhte hain (`git rm --cached`).
>
> **Project continuity:** Module 6 mein humne multiple commits aur amend kiya. Ab Module 7 mein hum `.gitignore` add karenge (ignore karenge `node_modules/`, `.env`, `*.log`) aur `git rm --cached` demonstrate karenge.

---

## Pehle samajh lo: Kuch files ignore kyun karte hain? (Foundation)

Har file repo mein nahi honi chahiye. Kuch files:

```
1. SECRETS          → .env, passwords, API keys   → leak hui to disaster!
2. GENERATED/BUILD  → node_modules/, dist/, build/ → bade, dobara ban sakte hain
3. LOGS/TEMP        → *.log, *.tmp, cache          → bekaar, har machine par alag
4. OS/EDITOR junk   → .DS_Store (macOS), Thumbs.db (Windows), .vscode/ (kuch)
```

In sabko commit karne ke **nuksaan:**
- Repo bada aur slow ho jaata hai (`node_modules/` mein hazaaron files).
- Secrets public ho jaate hain (GitHub par `.env` push = security incident).
- Har developer ki machine par alag hone waali files conflicts karti hain.

**Solution:** `.gitignore` file — Git ko bata do ki in patterns ko **untracked hi chhod do, status mein bhi mat dikhao, add bhi mat karo**.

> **Zaroori baat:** `.gitignore` sirf **untracked** files par kaam karta hai. Agar koi file **pehle se tracked** (committed) hai, to use `.gitignore` mein daalne se woh ignore **nahi** hogi — pehle `git rm --cached` se untrack karna padega (is module ke aakhir mein).

---

## CONCEPT — `.gitignore` file aur uske patterns

### `.gitignore` hai kya?
Ek plain text file (naam exactly `.gitignore`), aam taur par repo ke **root** mein. Har line ek pattern — jo match kare woh ignore.

### Pattern rules (detail ke saath)

| Pattern | Matlab | Example match |
|---------|--------|---------------|
| `file.txt` | Us naam ki file (kahin bhi) | `file.txt`, `src/file.txt` |
| `*.log` | `.log` se khatam hone waali saari files | `error.log`, `app.log` |
| `node_modules/` | `node_modules` naam ka **folder** (trailing `/`) | poora folder + andar sab |
| `build/` | `build` folder | `build/`, `src/build/` |
| `/config.js` | Sirf **root** ka `config.js` (leading `/`) | root `config.js` only, `src/config.js` NAHI |
| `temp/*.txt` | `temp` folder ke andar ki `.txt` files | `temp/a.txt` |
| `**/logs` | Kisi bhi depth par `logs` folder | `logs/`, `a/b/logs/` |
| `!important.log` | Exception — ignore ke bawjood yeh file **track karo** | `important.log` ko wapas include |
| `# comment` | Comment line (ignore hoti hai) | — |
| `*.tmp` phir `!keep.tmp` | Saari `.tmp` ignore, par `keep.tmp` nahi | — |

**Key symbols:**
- `*` → kuch bhi (ek path segment ke andar).
- `**` → kisi bhi number of directories.
- `/` (end mein) → sirf folder.
- `/` (start mein) → path root se (anchored).
- `!` (start mein) → **negation** (ignore ko undo karo us file ke liye).
- `#` → comment.
- Khaali line → ignore (readability ke liye use karo).

### Order matter karta hai
`!` (negation) tabhi kaam karta hai jab uske parent folder ko already exclude na kiya gaya ho. Rules upar se neeche padhe jaate hain; baad waala rule pehle ko override kar sakta hai.

---

## ⭐ Ek realistic Web Project ka `.gitignore`

Yeh ek typical Node.js/web project ke liye `.gitignore` hai (comments ke saath, taaki samajh aaye):

```gitignore
# ---- Dependencies ----
node_modules/

# ---- Environment / Secrets (NEVER commit) ----
.env
.env.local
.env.*.local

# ---- Logs ----
*.log
npm-debug.log*
yarn-debug.log*
logs/

# ---- Build / Production output ----
dist/
build/
.next/
out/

# ---- Caches ----
.cache/
.parcel-cache/
coverage/

# ---- OS junk ----
.DS_Store            # macOS
Thumbs.db            # Windows

# ---- Editor / IDE ----
.vscode/
.idea/
*.swp                # Vim swap files

# ---- Keep this file even though we ignore similar ----
!.gitkeep
```

> **Tip:** [github.com/github/gitignore](https://github.com/github/gitignore) par har language/framework ke ready-made `.gitignore` templates milte hain. Naye project mein waha se copy karna best practice hai.

---

## COMMAND 1 — `.gitignore` banana aur use karna

### 1. Command Name
`.gitignore` (file, koi command nahi — lekin iska workflow command jaisa hi hai)

### 2. Command Introduction
`.gitignore` file banakar usme patterns likhte ho; Git un patterns se match hone waali untracked files ko status/add mein se gayab kar deta hai.

### 3. Why Do We Need This?
`node_modules/`, `.env`, `*.log` jaisi files kabhi commit nahi honi chahiye. `.gitignore` inhe automatic chhupa deta hai taaki galti se `git add .` mein na aa jaayein.

### 4. Real-Life Analogy
Ek "Do Not Disturb" list — jin logon ko aap list mein daalte ho unki calls (files) aati hi nahi dikhti.

### 5. Command Syntax
```
# File ka naam exactly:
.gitignore
# Har line ek pattern:
<pattern>
```

### 6. Syntax Breakdown
- File ka naam `.gitignore` (dot se shuru, koi extension nahi).
- Location: aam taur par repo root (sub-folders mein bhi ho sakti hai, us folder par apply hoti hai).
- Har line = ek pattern (upar table).

### 7. Prerequisites
- Repo ke andar hona.
- Jo files ignore karni hain woh abhi **untracked** ho (tracked ho to pehle `git rm --cached` — aage).

### 8. Before Executing (Before State)
```
student-portfolio/
├── index.html      (committed)
├── style.css       (committed, Module 6)
├── about.html      (committed)
├── node_modules/   (untracked — maan lo npm install se aaya)
├── .env            (untracked — API key hai)
└── debug.log       (untracked — log file)

git status -s →  ?? node_modules/   ?? .env   ?? debug.log
```
Yeh teeno hum commit NAHI karna chahte.

### 9. Exact Terminal Command
```bash
# .gitignore banao (macOS/Linux)
printf "node_modules/\n.env\n*.log\n" > .gitignore

# phir dekho
git status
```
> Windows PowerShell: `Set-Content .gitignore "node_modules/`n.env`n*.log"` ya VS Code mein `.gitignore` file banakar teen lines likho:
> ```
> node_modules/
> .env
> *.log
> ```

### 10. Expected Terminal Output (`git status` ke baad)
```
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
	modified:   ... (agar koi)
Untracked files:
  (use "git add <file>..." to include in what will be committed)
	.gitignore

nothing added to commit but untracked files present
```
**Dhyaan do:** `node_modules/`, `.env`, `debug.log` ab status mein **dikhte hi nahi** — sirf nayi `.gitignore` file untracked dikh rahi hai. Yahi `.gitignore` ka kaam hai.

### 11. After Executing (After State)
- `node_modules/`, `.env`, `debug.log` ab Git ke liye "invisible" — `git add .` inhe nahi uthaega.
- `.gitignore` khud ek normal file hai jise aap commit karte ho (taaki poori team ko same ignore rules milein).

### 12. Internal Working
Jab Git working directory scan karta hai, har untracked file ko `.gitignore` patterns se match karta hai. Match hui to use status/add se exclude kar deta hai. `.gitignore` sirf **untracked** files par asar daalta hai — already tracked files ko nahi.

### 13. Visual Flow
```
Untracked file  ──►  .gitignore patterns se match?
                         │
              ┌──────────┴──────────┐
            MATCH                 NO MATCH
              │                      │
         IGNORE (chhupao)      status/add mein dikhao
```

### 14. Command Variations / Related
| Cheez | Kaam |
|-------|------|
| Root `.gitignore` | Poore repo par |
| Sub-folder `.gitignore` | Sirf us folder par |
| Global ignore (`git config --global core.excludesfile ~/.gitignore_global`) | Har repo par (OS junk jaise `.DS_Store` ke liye best) |
| `.git/info/exclude` | Local-only ignore (commit nahi hota, sirf aapki machine) |

### 15. Real-World Use Case
Har real project mein pehle din `.gitignore` banta hai. Node project mein `node_modules/` aur `.env` to must — bina inke repo unsafe aur bloated.

### 16. Common Mistakes
- **Sabse badi galti:** `.env` ya `node_modules/` ko `.gitignore` mein daalna **uske commit ho jaane ke baad** — ab ignore kaam nahi karega (tracked file hai). Fix: `git rm --cached` (aage).
- `.gitignore` ko khud commit karna bhool jaana — team ko rules nahi milte.
- Pattern galat (e.g. `node_modules` without `/` bhi chalega, par `/node_modules/` anchoring samajhna zaroori).

### 17. Troubleshooting
- **File ignore nahi ho rahi?** → Shayad woh pehle se tracked hai. `git check-ignore -v file` se check karo (agली command), ya `git rm --cached` karo.
- **`.gitignore` kaam nahi kar rahi?** → File ka naam exact `.gitignore` hai? Root mein hai? Pattern sahi hai?

### 18. Best Practices
- Project ke **shuru mein hi** `.gitignore` banao (commit se pehle).
- `.gitignore` ko commit karo.
- Secrets ke liye `.env` hamesha ignore; ek `.env.example` (bina real values) commit karo taaki team ko pata chale kaunse variables chahiye.

### 19. Student Practice
- **Easy:** `.gitignore` mein `*.log` daal kar ek `test.log` banao — `git status` mein woh gayab dekho.
- **Medium:** `node_modules/` aur `.env` dono add karo aur verify karo.
- **Challenging:** Ek `logs/` folder ignore karo par `logs/.gitkeep` ko `!logs/.gitkeep` se track karo (negation practice).

### 20. Interview Preparation
- **Q1:** `.gitignore` kya karti hai? → Specified patterns ki **untracked** files ko Git se ignore (status/add se exclude).
- **Q2:** Already committed file ko `.gitignore` mein daalne se ignore hogi? → **Nahi**, pehle `git rm --cached` chahiye.
- **Q3:** `*.log` pattern kya match karega? → Saari `.log` extension waali files.
- **Q4:** `!` pattern? → Negation — ignore ke bawjood us file ko track karo.
- **Scenario:** `.env` galti se commit ho gaya — kya karoge? → `git rm --cached .env`, `.gitignore` mein `.env`, commit; aur agar push ho chuka hai to key rotate karo (purani history mein abhi bhi hai).

### Output Format Block
```
COMMAND:            .gitignore (file)
PURPOSE:            Patterns se match untracked files ko Git se ignore karna
WHY:                node_modules/, .env, *.log galti se commit na ho
SYNTAX:             .gitignore file, har line ek pattern
SYNTAX BREAKDOWN:   *.log=extension, folder/=directory, !=negation, #=comment
BEFORE STATE:       node_modules/, .env, debug.log untracked (status mein)
PRACTICAL DEMO:     printf "node_modules/\n.env\n*.log\n" > .gitignore && git status
EXPECTED OUTPUT:    status mein sirf .gitignore untracked, baaki gayab
AFTER STATE:        Ignored files invisible to git add .
INTERNAL WORKING:   Scan time par untracked files ko patterns se match karke exclude
VARIATIONS:         root/sub-folder/global/.git info exclude
REAL-WORLD USE CASE:Har project mein day-1 node_modules + .env ignore
COMMON ERRORS:      Pehle se tracked file ignore na hona; .gitignore commit bhoolna
BEST PRACTICES:     Shuru mein banao, commit karo, .env.example rakho
PRACTICE:           *.log, node_modules, negation
INTERVIEW QUESTIONS:kya karti, tracked file, *.log, !, .env leak
```

---

## COMMAND 2 — `git check-ignore`

### 1. Command Name
`git check-ignore <path>`

### 2. Command Introduction
`git check-ignore` batata hai ki koi file/path `.gitignore` ke kisi rule se **ignore ho rahi hai ya nahi**, aur `-v` ke saath **kaunsa rule** use ho raha hai woh bhi.

### 3. Why Do We Need This?
Kabhi samajh nahi aata ki file ignore kyun ho rahi hai (ya kyun nahi). `check-ignore` debugging ke liye exact answer deta hai.

### 4. Real-Life Analogy
Airport par security check: "yeh item allowed hai ya nahi, aur kis rule ke hisaab se" — turant confirm.

### 5. Command Syntax
```
git check-ignore [-v] <path>
```

### 6. Syntax Breakdown
- `check-ignore` → ignore status check karo.
- `<path>` → file ya folder jisko check karna hai.
- `-v` (verbose) → match hone wala exact `.gitignore` file + line number + pattern dikhao.

### 7. Prerequisites
Repo + ek `.gitignore` file ka hona.

### 8. Before Executing
```
.gitignore mein: node_modules/ , .env , *.log
Hum check karna chahte hain ki .env ignore ho raha hai kya.
```

### 9. Exact Terminal Command
```bash
git check-ignore -v .env
git check-ignore -v debug.log
git check-ignore -v index.html
```

### 10. Expected Terminal Output
```
# .env ignored hai (verbose mein rule dikhta hai):
.gitignore:2:.env	.env

# debug.log *.log se match:
.gitignore:3:*.log	debug.log

# index.html ignore NAHI ho raha → koi output nahi, exit code 1
```
Format: `<gitignore-file>:<line-number>:<pattern>	<path>`

### 11. After Executing
Read-only — kuch change nahi. Sirf information mili.
**Exit codes:** ignore ho raha → exit `0`; nahi → exit `1` (scripts ke liye useful).

### 12. Internal Working
Git `<path>` ko saare applicable `.gitignore` files ke patterns se match karta hai aur jo pattern match karta hai use report karta hai (ya kuch nahi agar match nahi).

### 13. Visual Flow
```
git check-ignore -v .env
   → .gitignore line 2 "." .env  →  MATCH  →  ".gitignore:2:.env  .env"

git check-ignore -v index.html
   → koi pattern match nahi  →  (no output, exit 1)
```

### 14. Command Variations
| Command | Kya karti hai |
|---------|---------------|
| `git check-ignore file` | Ignore ho raha hai to path print |
| `git check-ignore -v file` | Match karne wala exact rule dikhao |
| `git check-ignore -v *` | Saari files check (glob shell expand karega) |
| `git check-ignore --no-index file` | Index ko ignore karke sirf rules se check |

### 15. Real-World Use Case
"Yeh file commit kyun nahi ho rahi?" — developer `git check-ignore -v file` se turant pata lagata hai ki kaunsa rule block kar raha hai.

### 16. Common Mistakes
- Bina `-v` chala kar confuse hona ki output kyun nahi — bina `-v` sirf path print hota hai (woh bhi sirf jab ignore ho); `-v` se clarity milti hai.
- Tracked file par check karna — `check-ignore` ignore-rules dekhta hai, tracking status alag cheez hai.

### 17. Troubleshooting
- **Koi output nahi + expect kiya tha ignore hoga** → pattern match nahi kar raha; `.gitignore` pattern dobara dekho.
- **Ignore ho raha dikhta hai par file phir bhi track hai** → file pehle se committed hai (`.gitignore` tracked par asar nahi; `git rm --cached` chahiye).

### 18. Best Practices
- Hamesha `-v` ke saath use karo — rule + line number se debugging aasaan.
- Naya `.gitignore` likhne ke baad `git check-ignore -v` se test karo.

### 19. Student Practice
- **Easy:** `git check-ignore -v .env` chalao, rule dekho.
- **Medium:** `git check-ignore -v index.html` chalao — koi output nahi (ignore nahi ho raha).
- **Challenging:** Ek file banao jo do patterns se match kar sakti ho, dekho kaunsa rule report hota hai.

### 20. Interview Preparation
- **Q1:** `git check-ignore` kyun? → Confirm karne ke liye ki file ignore ho rahi hai aur kaunse rule se.
- **Q2:** `-v` kya add karta hai? → Match karne wala gitignore file + line + pattern.
- **Q3:** Exit code 1 ka matlab? → File ignore nahi ho rahi.
- **Scenario:** Team member bolta hai "mera config file commit nahi ho raha" → `git check-ignore -v config.js` se dikhao kaunsa rule block kar raha hai.

### Output Format Block
```
COMMAND:            git check-ignore [-v] <path>
PURPOSE:            Verify karna ki file ignore ho rahi hai + kaunse rule se
WHY:                "File commit kyun nahi ho rahi" debugging
SYNTAX:             git check-ignore [-v] <path>
SYNTAX BREAKDOWN:   -v = verbose (file:line:pattern dikhao)
BEFORE STATE:       .gitignore mein node_modules/, .env, *.log
PRACTICAL DEMO:     git check-ignore -v .env
EXPECTED OUTPUT:    .gitignore:2:.env   .env   (index.html par koi output nahi)
AFTER STATE:        Read-only; exit 0 (ignored) / 1 (not)
INTERNAL WORKING:   Path ko patterns se match, matching rule report
VARIATIONS:         -v, --no-index, glob
REAL-WORLD USE CASE:Ignore debugging
COMMON ERRORS:      Bina -v confusion; tracked file alag cheez
BEST PRACTICES:     Hamesha -v; naya gitignore test karo
PRACTICE:           .env check, index.html (no output), multi-pattern
INTERVIEW QUESTIONS:kyun, -v, exit 1, team scenario
```

---

## COMMAND 3 — `git rm --cached`

### 1. Command Name
`git rm --cached <file>`

### 2. Command Introduction
`git rm --cached` ek file ko **Git ki tracking (index) se hataata hai** lekin use **disk par bilkul salamat chhod deta hai**. Yaani file aapke folder mein rahegi, bas ab Git use track nahi karega.

### 3. Why Do We Need This?
Sabse common case: aapne galti se koi file (jaise `.env` ya `node_modules/`) commit kar di, phir realize hua ki ise ignore karna chahiye tha. Use untrack karna hai **par local file delete nahi karni**. `--cached` bilkul yahi karta hai.

### 4. Real-Life Analogy
Library ke register se ek kitaab ka naam kaat dena (ab library track nahi karegi), par kitaab aapke paas ghar par rehti hai. `git rm --cached` = sirf register se naam hatana, kitaab ghar par.

### 5. Command Syntax
```
git rm --cached <file>
git rm -r --cached <folder>/   # folder ke liye recursive
```

### 6. Syntax Breakdown
- `rm` → remove.
- `--cached` → **sirf index (staging/tracking)** se hataao, disk par rakho.
- `-r` → folder (recursive) ke liye.

### 7. Prerequisites
File **tracked** honi chahiye (pehle commit ho chuki). Untracked file par `--cached` ki zaroorat nahi.

### 8. Before Executing (Before State)
```
Maan lo .env galti se pehle commit ho chuki hai (tracked).
student-portfolio/
├── index.html
├── .env            (TRACKED — galti se committed!)
└── .gitignore      (abhi .env likha, par tracked hone se ignore kaam nahi kar raha)

git status → .env ab bhi tracked, changes dikhati hai
git check-ignore -v .env → rule dikhta hai PAR file tracked hai, isliye ignore effective nahi
```

### 9. Exact Terminal Command
```bash
git rm --cached .env
```
> Folder (e.g. galti se committed `node_modules/`) ke liye: `git rm -r --cached node_modules/`

### 10. Expected Terminal Output
```
rm '.env'
```

### 11. After Executing (After State)
- `.env` **disk par salamat** hai (khula karke dekho, content waisa hi).
- Git ab use **untracked** maanta hai: `git status -s` → `D  .env` (staged deletion from tracking) + `?? .env` ke jaisa behaviour — asal mein ab `.gitignore` ka `.env` rule effective ho jaayega.
- Ab aapko yeh deletion **commit** karni padegi taaki `.env` repo se nikal jaaye going forward.

### 12. Internal Working
Git file ki entry **index se hata deta hai** par working directory ki file ko chhoomta tak nahi (`--cached` ki wajah se). Commit karne par is "untrack" ko record kiya jaata hai. Ab kyunki file untracked ho gayi aur `.gitignore` mein hai, aage se Git use ignore karega.

> **Zaroori note:** `git rm --cached` file ko **future commits** se hata deta hai, par **purani history (pehle waale commits) mein woh abhi bhi maujood hai**. Agar woh ek secret tha (jaise API key) aur repo kahin push ho chuka hai, to history se poori tarah mitaana (`git filter-repo` / BFG) + **key rotate karna** zaroori hai. `--cached` sirf aage ke liye hataata hai.

### 13. Visual Flow
```
BEFORE:  .env  → [Index/tracked] + [Disk]
             │  git rm --cached .env
             ▼
AFTER:   .env  → [Index se gayab] + [Disk par SALAMAT]
             │  git commit
             ▼
   Aage ke commits mein .env nahi; .gitignore ab use chhupata hai
```

### 14. Command Variations
| Command | Kya karti hai |
|---------|---------------|
| `git rm --cached file` | Ek file untrack (disk par rehti) |
| `git rm -r --cached folder/` | Poora folder untrack (disk par rehta) |
| `git rm file` | Disk + index **dono** se delete (Module 5) |
| `git rm -r --cached .` | **Poore repo** ko untrack (phir `.gitignore` apply karke dobf add karne ke liye — advanced reset) |

> **Farak yaad rakho:** `git rm file` = file gayab (disk se bhi). `git rm --cached file` = file disk par rehti, bas tracking se nikalti.

### 15. Real-World Use Case
- Galti se committed `.env` / `config` / `node_modules/` ko repo se nikalna bina local kaam kharaab kiye.
- Ek bade generated folder ko repo se hatana jab realize ho ki use ignore karna tha.

### 16. Common Mistakes
- `--cached` bhool kar `git rm .env` kar dena → local `.env` **delete** ho jaata hai (data loss!). Isliye untrack ke liye `--cached` zaroori.
- Yeh sochna ki `--cached` + commit se secret history se bhi mit gaya — **nahi**, purani history mein reh jaata hai; key rotate karo.
- `.gitignore` mein pattern add karna bhool jaana → agли baar phir track ho sakti hai.

### 17. Troubleshooting
- **`fatal: pathspec '.env' did not match any files`** → file tracked hi nahi thi (ya naam galat). Tracked na ho to `--cached` ki zaroorat nahi.
- Galti se `--cached` ke bina chala kar local file delete ho gayi? → Agar commit nahi ki to `git restore .env` se wapas.

### 18. Best Practices
- Untrack ka standard combo:
  1. `git rm --cached <file>`
  2. `.gitignore` mein pattern add karo (taaki dobara track na ho)
  3. `git commit -m "chore: stop tracking <file>, add to gitignore"`
- Secret tha to **key rotate** zaroor karo.

### 19. Student Practice
- **Easy:** Ek dummy `secret.txt` banao, commit karo, phir `git rm --cached secret.txt` karke dekho file disk par rehti hai par `git status` untracked dikhata hai.
- **Medium:** Upar ke baad `.gitignore` mein `secret.txt` add karke commit karo; verify `git check-ignore -v secret.txt`.
- **Challenging:** Ek folder `cache/` commit karke `git rm -r --cached cache/` se untrack karo, phir `.gitignore` mein `cache/` daalkar commit karo.

### 20. Interview Preparation
- **Q1:** `git rm --cached` vs `git rm`? → `--cached` sirf tracking se hataata (disk par rehti); bina `--cached` disk se bhi delete.
- **Q2:** Kab use karte hain? → Galti se committed file ko untrack karne ke liye bina local delete kiye (e.g. `.env`).
- **Q3:** `--cached` + commit ke baad kya secret history se mit jaata hai? → Nahi, purani history mein rehta; filter-repo/BFG + key rotation chahiye.
- **Q4:** `.env` tracked hai aur `.gitignore` mein bhi — ignore kyun nahi ho raha? → `.gitignore` tracked files par asar nahi karta; pehle `git rm --cached .env`.
- **Scenario:** `node_modules/` galti se poora commit ho gaya → `git rm -r --cached node_modules/`, `.gitignore` mein `node_modules/`, commit.

### Output Format Block
```
COMMAND:            git rm --cached <file>
PURPOSE:            File ko tracking (index) se hataana par disk par rakhna
WHY:                Galti se committed file (jaise .env) untrack karna bina local delete
SYNTAX:             git rm --cached <file>   (folder: git rm -r --cached folder/)
SYNTAX BREAKDOWN:   --cached = sirf index se hatao; -r = recursive folder
BEFORE STATE:       .env galti se tracked/committed
PRACTICAL DEMO:     git rm --cached .env
EXPECTED OUTPUT:    rm '.env'
AFTER STATE:        .env disk par salamat, Git ke liye untracked; commit karna padega
INTERNAL WORKING:   Index se entry hatao, working file chhoda; commit record karta hai
VARIATIONS:         -r --cached folder/, git rm (disk+index), rm -r --cached .
REAL-WORLD USE CASE:.env / node_modules/ repo se nikalna safely
COMMON ERRORS:      --cached bhoolna (local delete!); history mein secret reh jaana
BEST PRACTICES:     rm --cached + gitignore + commit; secret ho to key rotate
PRACTICE:           secret.txt untrack, folder untrack, gitignore verify
INTERVIEW QUESTIONS:--cached vs rm, kab, history, tracked+ignore, node_modules
```

---

## 🔗 Teeno ko jodne wala complete workflow (galti se committed `.env` theek karna)

Yeh poora real scenario — Module 7 ka saar:

```bash
# 1. Problem: .env galti se commit ho gaya, ab ignore karna hai
git check-ignore -v .env         # abhi shayad koi output nahi (ignore rule nahi ya tracked)

# 2. Tracking se hatao (disk par rakho)
git rm --cached .env             # output: rm '.env'

# 3. .gitignore mein add karo (taaki dobara track na ho)
#    .gitignore mein yeh line: .env

# 4. Verify ab ignore ho raha hai
git check-ignore -v .env         # ab: .gitignore:X:.env   .env

# 5. Commit karo yeh fix
git commit -am "chore: stop tracking .env and add to gitignore"

# 6. Agar yeh secret tha aur push ho chuka hai → KEY ROTATE karo
#    (purani history mein .env abhi bhi hai)
```

---

# 🧪 Module 7 — Practice Pack

## A) 5 MCQs
1. `.gitignore` kaunsi files par asar daalti hai?
   a) Saari files  b) Sirf **untracked** files  c) Sirf tracked files  d) Sirf committed files

2. `node_modules/` ko ignore karne ke liye `.gitignore` mein kya likhenge?
   a) `node_modules`  b) `node_modules/`  c) `*.node_modules`  d) `!node_modules`  (b aur a dono valid, par folder ke liye best?)

3. `git check-ignore -v .env` ka `-v` kya dikhata hai?
   a) Sirf file ka naam  b) Match karne wala gitignore file + line + pattern  c) File ka content  d) Commit history

4. `git rm --cached .env` ke baad `.env` file ka kya hota hai?
   a) Disk se bhi delete  b) Disk par salamat rehti, bas tracking se hatti  c) Rename ho jaati  d) Commit ho jaati

5. Ek file pehle se committed hai aur aap use `.gitignore` mein daalte ho — kya woh ignore hogi?
   a) Haan turant  b) Nahi, pehle `git rm --cached` karna padega  c) Haan agar restart karein  d) Nahi, kabhi nahi

## B) 3 Command-Based Exercises
1. Ek `.gitignore` banao jo ignore kare: `node_modules/`, `.env`, aur saari `*.log` files.
2. `git check-ignore -v` se verify karo ki `.env` aur ek `app.log` dono ignore ho rahe hain, aur `index.html` nahi.
3. Ek dummy `secret.txt` commit karke use `git rm --cached` se untrack karo bina disk se delete kiye, phir `.gitignore` mein daalkar commit karo.

## C) 2 Debugging Questions
1. Student: "Maine `.env` ko `.gitignore` mein daal diya par `git status` abhi bhi use modified dikha raha hai aur commit karne ko keh raha hai. Kyun aur kaise theek karun?"
2. Student: "Maine `git rm .env` chalaya (bina `--cached`) aur ab meri local `.env` file gayab ho gayi! Maine abhi commit nahi kiya hai. Kaise wapas laaun?"

## D) 1 Real-World Scenario
Aapne `student-portfolio` par `npm install` chalaya jisse `node_modules/` (hazaaron files) ban gaya, aur ek `.env` file banayi jisme ek API key hai. Aap jaldi mein `git add .` aur `git commit -m "add stuff"` kar baithe — ab dono galti se commit ho gaye. Repo abhi GitHub par **push nahi** hua. Step-by-step batao kaise safely dono ko repo se hataoge (local files kharaab kiye bina), aur aage se galti rokne ke liye kya karoge.

## E) 1 Practical Assignment
`student-portfolio` mein:
1. Ek realistic web-project `.gitignore` banao (kam se kam: `node_modules/`, `.env`, `*.log`, `.DS_Store`, `dist/`).
2. Ek `node_modules/` folder aur ek `.env` file banakar (dummy content) `git status` se verify karo ki woh dikh nahi rahe.
3. `git check-ignore -v` se teen alag files test karke output note karo.
4. Ek file `old-config.json` ko pehle commit karo, phir `git rm --cached` + `.gitignore` + commit se untrack karo. Verify ki disk par file abhi bhi hai.
5. Likho: `git rm` aur `git rm --cached` mein kya farak hai (apne words mein).

---

## ✅ Module 7 — Answer Key

**MCQs:** 1-b · 2-b (`node_modules/` — trailing slash folder ke liye best/clearest) · 3-b · 4-b · 5-b

**Command Exercises:**
1. `.gitignore` content:
   ```
   node_modules/
   .env
   *.log
   ```
2. `git check-ignore -v .env` → `.gitignore:2:.env   .env`; `git check-ignore -v app.log` → `.gitignore:3:*.log   app.log`; `git check-ignore -v index.html` → koi output nahi (exit 1).
3. `git add secret.txt && git commit -m "temp"` → `git rm --cached secret.txt` → `.gitignore` mein `secret.txt` → `git commit -m "chore: stop tracking secret.txt"` (file disk par abhi bhi maujood).

**Debugging:**
1. `.env` pehle se **tracked** (committed) hai, aur `.gitignore` sirf **untracked** files par asar daalti hai — isliye abhi bhi dikh rahi. Fix: `git rm --cached .env` (disk par rehti) → `.gitignore` mein `.env` (agar nahi hai) → `git commit -am "chore: stop tracking .env"`. Secret tha to key rotate karo.
2. `git rm` (bina `--cached`) ne file **disk se bhi delete** kar di aur deletion stage kar di. Kyunki abhi **commit nahi** kiya, file wapas laane ke liye: `git restore --staged .env` (unstage deletion) phir `git restore .env` (disk par wapas). Ya seedha `git checkout -- .env`. Aage se untrack karne ke liye `--cached` use karo.

**Scenario (model answer):**
```
# node_modules aur .env dono untrack karo (disk par salamat)
git rm -r --cached node_modules/
git rm --cached .env

# .gitignore banao/update karo:
#   node_modules/
#   .env

# verify
git check-ignore -v .env
git check-ignore -v node_modules/

# fix commit karo
git commit -m "chore: stop tracking node_modules and .env; add gitignore"
```
Local `node_modules/` aur `.env` disk par bache rahenge. Kyunki abhi **push nahi** hua, remote par kuch leak nahi hua — par agar push hota to `.env` ki API key ko **rotate** karna zaroori hota (history mein reh jaati). Aage se: project ke **shuru mein hi** `.gitignore` banao aur `git add .` se pehle `git status` dekho.

**Assignment:** Checklist — (1) proper multi-line `.gitignore`, (2) `node_modules/` + `.env` status mein nahi dikhte, (3) teen `check-ignore -v` outputs note (2 ignored with rule, 1 not), (4) `old-config.json` untracked but disk par maujood, (5) `git rm` (disk+index delete) vs `git rm --cached` (sirf index, disk par rehti) ka saaf farak.

---

> **Level 2 complete!** Aapne file tracking (M5), commit management (M6), aur file ignoring (M7) master kar liya — yaani **daily Git workflow**. Ab `student-portfolio` mein files, commits, aur ek acha `.gitignore` sab set hai.
>
> **Aage Level 3 (Module 8+):** Branching, merging, aur GitHub — team ke saath kaam karna.
