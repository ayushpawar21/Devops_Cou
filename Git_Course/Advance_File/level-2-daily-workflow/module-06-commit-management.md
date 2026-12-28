# Module 6 — Commit Management (Level 2: Daily Git Workflow)

> **Is module mein kya sikhenge:** Staged changes ko permanently kaise save karte hain (`git commit` aur uske shortcuts), ache commit messages kaise likhte hain, galat commit ko kaise sudhaarte hain (`--amend`), aur history ko kaise padhte hain (`git log` ki variations + `git show`).
>
> **Project continuity:** Module 5 mein humne `style.css` aur `about.html` stage kiya. Ab Module 6 mein in changes ke **multiple commits** banayenge aur ek commit ko `--amend` se sudhaarenge.

---

## Pehle samajh lo: Commit kya hai? (Foundation)

Ek **commit** aapke project ka ek **permanent snapshot** hai ek point in time par. Har commit ke saath hota hai:

```
- Ek unique ID (SHA hash, e.g. a1b2c3d... — 40 characters ka)
- Author (kisne banaya) + email
- Date/time
- Commit message (kya aur kyun badla)
- Parent commit ka reference (pichla commit) — isse history banti hai
- Snapshot of all tracked files us waqt
```

**Commit history ek chain hai:**
```
C1 ──► C2 ──► C3 ──► C4  (HEAD → main)
(har commit apne parent ko point karta hai)
```

**Staging se commit tak ka flow (Module 5 ka next step):**
```
Working Directory ─(git add)─► Staging Area ─(git commit)─► Repository
```

> **HEAD kya hai?** `HEAD` ek pointer hai jo batata hai ki abhi aap kis commit par ho (aam taur par latest commit of current branch).

---

## ⭐ KEY CONCEPT — Acha Commit Message kaise likhein?

Commit message aapke aane waale self (aur teammates) ke liye ek note hai — "yeh commit kya karta hai aur kyun".

**Golden rules:**
1. **Subject line** (pehli line) = **50 characters** tak, concise.
2. **Imperative mood** mein likho: "Add login page" (NOT "Added" ya "Adding"). Soch: "Yeh commit _karega_ ___".
3. Subject ke baad **ek blank line**, phir detailed body (agar zaroori ho) — `72 chars` par wrap.
4. **Kya** badla kam, **kyun** badla zyada important body mein.
5. Capital letter se shuru, end mein full-stop optional (subject mein avoid).

**Conventional Commits** (industry standard, optional lekin popular):
```
<type>: <subject>

type ho sakta hai:
  feat     → nayi feature
  fix      → bug fix
  docs     → documentation
  style    → formatting (code logic change nahi)
  refactor → code restructure (behaviour same)
  test     → tests add/fix
  chore    → build/config/maintenance
```

**Examples:**
```
✅ Acha:   feat: add responsive navbar to homepage
✅ Acha:   fix: correct email validation regex
❌ Bura:   update                     (kya update? kuch pata nahi)
❌ Bura:   asdf                        (meaningless)
❌ Bura:   Fixed the bug and also added new feature and changed css   (ek commit mein bahut kuch)
```

**Rule of thumb:** Agar aap "and" likh rahe ho message mein, shayad yeh do alag commits hone chahiye.

---

## COMMAND 1 — `git commit`

### 1. Command Name
`git commit`

### 2. Command Introduction
`git commit` staging area ke saare changes ka ek permanent snapshot banata hai repository mein. Bina `-m` ke chalane par yeh ek text editor khol deta hai message likhne ke liye.

### 3. Why Do We Need This?
Staging area temporary hai. Commit karke hi aap apna kaam history mein **permanently** save karte ho, jahan se recover ho sake, share ho sake, revert ho sake.

### 4. Real-Life Analogy
Video game mein **"Save Point"**. Jab bhi commit karte ho, ek checkpoint ban jaata hai jahan aap kabhi bhi wapas aa sakte ho.

### 5. Command Syntax
```
git commit
```

### 6. Syntax Breakdown
- `commit` → staged changes ko repo mein save karo.
- Bina flag ke → default editor (Vim/Nano/VS Code) khulta hai message ke liye.

### 7. Prerequisites
- Kuch changes **staged** hone chahiye (`git add` ho chuka ho).
- `user.name` aur `user.email` configured ho (Module 3).

### 8. Before Executing (Before State)
```
git status -s →  A  style.css   A  about.html   (staged, Module 5 se)
```

### 9. Exact Terminal Command
```bash
git commit
```

### 10. Expected Terminal Output
Editor khulta hai (illustrative, Nano example):
```
# Please enter the commit message for your changes. Lines starting
# with '#' will be ignored, and an empty message aborts the commit.
#
# On branch main
# Changes to be committed:
#	new file:   style.css
#	new file:   about.html
```
Aap upar message type karke save+close karte ho. Phir:
```
[main 7f3a9c2] feat: add stylesheet and about page
 2 files changed, 20 insertions(+)
 create mode 100644 style.css
 create mode 100644 about.html
```
> `7f3a9c2` = illustrative short SHA (aapke system par alag hoga).

### 11. After Executing (After State)
- Nayi commit history mein add. `HEAD` + `main` ab is nayi commit par.
- `git status` → `nothing to commit, working tree clean`.

### 12. Internal Working
Git karta hai:
1. Staging area (index) se ek **tree object** banata hai (folder+files ka structure).
2. Ek **commit object** banata hai jisme tree + parent commit + author + message hota hai.
3. Current branch (`main`) ka pointer is nayi commit par move kar deta hai.

### 13. Visual Flow
```
Staging Area (index)
      │  git commit
      ▼
New Commit Object (SHA) ──parent──► Previous Commit
      ▲
   HEAD → main (ab yahan)
```

### 14. Command Variations
| Command | Kya karti hai |
|---------|---------------|
| `git commit` | Editor khole message ke liye |
| `git commit -m "msg"` | Inline message, editor nahi |
| `git commit -am "msg"` | Tracked files ko auto-stage + commit |
| `git commit --amend` | Pichli commit sudhaaro |
| `git commit -v` | Editor mein diff bhi dikhaye |

### 15. Real-World Use Case
Jab commit message detailed body ke saath chahiye (kyun, context, issue number), developers `git commit` (bina -m) use karte hain taaki editor mein multi-line likh saken.

### 16. Common Mistakes
- Bina kuch stage kiye `git commit` chalana → "nothing to commit".
- Editor khulne par confuse ho jaana (Vim mein phans jaana — neeche troubleshooting).

### 17. Troubleshooting
- **Vim mein phans gaye?** → `Esc` dabao, phir `:q!` type karke Enter (bina save exit), ya message likh kar `:wq`.
- **Error:** `Author identity unknown` → `git config --global user.name "..."` aur `user.email "..."` set karo (Module 3).
- Khaali message save kiya → commit abort ho jaata hai.

### 18. Best Practices
- Default editor VS Code set karo: `git config --global core.editor "code --wait"`.
- Har commit ek logical, complete unit ho.

### 19. Student Practice
- **Easy:** Staged `style.css` ko `git commit` (editor) se commit karo.
- **Medium:** Editor mein multi-line message (subject + body) likho.
- **Challenging:** `git commit -v` chalakar editor mein diff dekhte hue message likho.

### 20. Interview Preparation
- **Q1:** Commit kya save karta hai? → Staging area ka snapshot + metadata (author, message, parent).
- **Q2:** Staging aur commit mein farak? → Staging = next commit ki taiyaari (temporary); commit = permanent save.
- **Q3:** HEAD kya hai? → Pointer to current commit/branch.
- **Scenario:** `git commit` ne editor khola par aap nikal nahi pa rahe (Vim) → `Esc` phir `:wq` (save) ya `:q!` (abort).

### Output Format Block
```
COMMAND:            git commit
PURPOSE:            Staged changes ka permanent snapshot banana
WHY:                Kaam ko history mein permanently save karna
SYNTAX:             git commit
SYNTAX BREAKDOWN:   commit = save staged; no flag = editor khulta hai
BEFORE STATE:       style.css, about.html staged
PRACTICAL DEMO:     git commit  (editor mein message likho)
EXPECTED OUTPUT:    [main 7f3a9c2] ... / 2 files changed
AFTER STATE:        Nayi commit, working tree clean
INTERNAL WORKING:   tree object + commit object + branch pointer move
VARIATIONS:         -m, -am, --amend, -v
REAL-WORLD USE CASE:Detailed multi-line messages
COMMON ERRORS:      nothing to commit; Vim trap; identity unknown
BEST PRACTICES:     VS Code as editor; logical commits
PRACTICE:           editor commit, multi-line, -v
INTERVIEW QUESTIONS:commit kya save karta, staging vs commit, HEAD
```

---

## COMMAND 2 — `git commit -m`

### 1. Command Name
`git commit -m "message"`

### 2. Command Introduction
Sabse zyada use hone waali commit form — message ko **seedha command mein** de do, editor khulta hi nahi.

### 3. Why Do We Need This?
Fast workflow. Short, clear message ke liye editor kholna waste of time hai.

### 4. Real-Life Analogy
Form bharte waqt "comments" box mein ek line likh kar turant submit — alag page kholne ki zaroorat nahi.

### 5. Command Syntax
```
git commit -m "your message here"
```

### 6. Syntax Breakdown
- `-m` → message flag.
- `"..."` → commit message (quotes mein, taaki spaces sahi lagein).
- Multiple `-m` → har ek alag paragraph banta hai: `git commit -m "subject" -m "body"`.

### 7. Prerequisites
Changes staged hone chahiye.

### 8. Before Executing
```
git add style.css
git status -s →  A  style.css
```

### 9. Exact Terminal Command
```bash
git commit -m "feat: add base stylesheet for portfolio"
```

### 10. Expected Terminal Output
```
[main a1b2c3d] feat: add base stylesheet for portfolio
 1 file changed, 3 insertions(+)
 create mode 100644 style.css
```
> `a1b2c3d` = illustrative short SHA.

### 11. After Executing
Nayi commit ban gayi; `main` + `HEAD` aage move; working tree clean.

### 12. Internal Working
Same as `git commit`, bas message editor ke bajaye `-m` se le liya.

### 13. Visual Flow
```
git add style.css ──► staged ──► git commit -m "..." ──► new commit (a1b2c3d)
```

### 14. Command Variations
- `git commit -m "subject" -m "detailed body"` → subject + body.
- `git commit -m "msg" --no-verify` → pre-commit hooks skip (careful).

### 15. Real-World Use Case
Daily workflow ki 90% commits `-m` se hoti hain — chhoti, clear, ek-line.

### 16. Common Mistakes
- Quotes bhool jaana → shell confuse ho jaata hai.
- Bekaar message ("update", "fix") — Module ke start waale rules yaad karo.

### 17. Troubleshooting
- Shell mein `>` prompt aa gaya (quote band nahi hua) → `Ctrl+C` se cancel karo, dobara proper quotes ke saath likho.

### 18. Best Practices
- Imperative + concise subject.
- Short change ke liye `-m`; detailed context chahiye to bina `-m` (editor).

### 19. Student Practice
- **Easy:** `git commit -m "feat: add stylesheet"`.
- **Medium:** `about.html` stage karke subject+body ke saath 2 `-m` commit karo.
- **Challenging:** 3 alag chhote commits banao Conventional Commits format follow karte hue (feat/fix/docs).

### 20. Interview Preparation
- **Q1:** `-m` ka faida? → Editor kholne ki zaroorat nahi, fast.
- **Q2:** Multi-paragraph message `-m` se kaise? → Multiple `-m` flags.
- **Scenario:** Ek-line bug fix commit karna hai jaldi → `git commit -m "fix: ..."`.

### Output Format Block
```
COMMAND:            git commit -m "message"
PURPOSE:            Inline message ke saath commit (editor nahi)
WHY:                Fast daily workflow
SYNTAX:             git commit -m "message"
SYNTAX BREAKDOWN:   -m = message flag; "..." = message; multiple -m = paragraphs
BEFORE STATE:       style.css staged
PRACTICAL DEMO:     git commit -m "feat: add base stylesheet for portfolio"
EXPECTED OUTPUT:    [main a1b2c3d] ... / 1 file changed
AFTER STATE:        Nayi commit, clean tree
INTERNAL WORKING:   Same as commit; message -m se
VARIATIONS:         multiple -m, --no-verify
REAL-WORLD USE CASE:90% daily commits
COMMON ERRORS:      quotes bhoolna, meaningless message
BEST PRACTICES:     imperative concise subject
PRACTICE:           single, subject+body, 3 conventional
INTERVIEW QUESTIONS:-m faida, multi-paragraph
```

---

## COMMAND 3 — `git commit -am`

### 1. Command Name
`git commit -am "message"` (ya `git commit -a -m`)

### 2. Command Introduction
Yeh `-a` (auto-stage) aur `-m` (message) ko mila deta hai: saari **already tracked** modified/deleted files ko **auto-stage karke seedha commit** kar deta hai — alag `git add` ki zaroorat nahi.

### 3. Why Do We Need This?
Jab aap sirf pehle se tracked files edit karte ho (koi nayi file nahi), to `git add` + `git commit` do steps ko ek mein kar deta hai.

### 4. Real-Life Analogy
"Select all my known items and checkout" — ek button mein cart bharna + order dono.

### 5. Command Syntax
```
git commit -am "message"
```

### 6. Syntax Breakdown
- `-a` → saari **tracked** files ke changes auto-stage (modified + deleted).
- `-m` → message.
- **Important:** `-a` **untracked (nayi) files ko stage NAHI karta!**

### 7. Prerequisites
File pehle se tracked (committed at least once) ho aur modified ho.

### 8. Before Executing
```
index.html already committed. Ab usme ek line add ki (modified, not staged).
git status -s →  M index.html
```

### 9. Exact Terminal Command
```bash
git commit -am "docs: add welcome heading to homepage"
```

### 10. Expected Terminal Output
```
[main b2c3d4e] docs: add welcome heading to homepage
 1 file changed, 1 insertion(+)
```
> `b2c3d4e` = illustrative short SHA.

### 11. After Executing
`index.html` ka change auto-staged + committed, ek hi step mein. Working tree clean.

### 12. Internal Working
Git pehle saari tracked modified/deleted files par internally `git add` chalata hai, phir normal commit. Nayi (untracked) files chhod deta hai.

### 13. Visual Flow
```
Modified tracked files
      │  -a (auto git add)
      ▼
   Staged
      │  -m commit
      ▼
   New commit    (nayi/untracked files SKIP)
```

### 14. Command Variations
- `git commit -a` → auto-stage + editor (bina -m).
- `git commit -am "..."` → auto-stage + inline message.

### 15. Real-World Use Case
Jab aap ek existing file mein quick fix karte ho (nayi file nahi), `-am` se ek command mein ho jaata hai.

### 16. Common Mistakes
- **Sabse badi galti:** sochna ki `-a` nayi files bhi uthaega. **Nahi!** Nayi files ke liye `git add` zaroori hai. `-a` = sirf tracked.
- Isliye naye project mein `-am` se pehli baar file miss ho jaati hai.

### 17. Troubleshooting
- `-am` ke baad bhi nayi file commit nahi hui → woh untracked thi. `git add newfile` karke dobara commit.

### 18. Best Practices
- `-am` tabhi jab aapko **pakka** pata ho ki sirf tracked files badli hain.
- Doubt ho to pehle `git status`, phir decide.

### 19. Student Practice
- **Easy:** `index.html` edit karke `git commit -am "..."`.
- **Medium:** Ek nayi file banao + ek tracked file edit karo, `-am` chalao — dekho nayi file commit nahi hoti, status mein `??` reh jaati hai.
- **Challenging:** `-am` ke baad `git status` se verify karo ki tracked change gaya aur nayi file reh gayi.

### 20. Interview Preparation
- **Q1:** `-am` kya karta hai? → Tracked files auto-stage + commit ek step mein.
- **Q2:** `-a` nayi files uthaega? → **Nahi**, sirf tracked.
- **Q3:** `git add .` + `commit -m` vs `commit -am` mein farak? → `add .` nayi files bhi uthaega, `-a` nahi.
- **Scenario:** Nayi file bana kar `-am` kiya par woh commit nahi hui — kyun? → `-a` untracked files ko ignore karta hai; `git add` karna padega.

### Output Format Block
```
COMMAND:            git commit -am "message"
PURPOSE:            Tracked files auto-stage + commit ek step mein
WHY:                Existing files ke quick fixes fast commit
SYNTAX:             git commit -am "message"
SYNTAX BREAKDOWN:   -a = auto-stage tracked; -m = message; untracked SKIP
BEFORE STATE:       index.html modified (tracked)
PRACTICAL DEMO:     git commit -am "docs: add welcome heading to homepage"
EXPECTED OUTPUT:    [main b2c3d4e] ... / 1 file changed
AFTER STATE:        Change committed, clean tree
INTERNAL WORKING:   Internal git add on tracked files + commit
VARIATIONS:         -a (editor), -am (inline)
REAL-WORLD USE CASE:Existing file quick fix
COMMON ERRORS:      Nayi files uthane ki galat ummeed
BEST PRACTICES:     Sirf jab tracked-only changes pakka ho
PRACTICE:           edit+commit, nayi file skip test
INTERVIEW QUESTIONS:-am kya, nayi files, vs add .
```

---

## COMMAND 4 — `git commit --amend`

### 1. Command Name
`git commit --amend`

### 2. Command Introduction
`--amend` **pichli (last) commit ko badal deta hai** — ya message sudhaarne ke liye, ya usme koi reh gayi file jodne ke liye. Ek nayi commit nahi banti, purani **replace** ho jaati hai.

### 3. Why Do We Need This?
Aksar commit ke turant baad realize hota hai: "message mein typo tha" ya "ek file add karna bhool gaya". `--amend` isko saaf tarike se theek karta hai, bina ek naya "fix typo" commit banaye.

### 4. Real-Life Analogy
Abhi-abhi bheja hua message edit karna (WhatsApp "edit") — naya message nahi, wahi message theek.

### 5. Command Syntax
```
git commit --amend [-m "new message"]
```

### 6. Syntax Breakdown
- `--amend` → last commit ko modify.
- `-m "..."` optional → naya message; bina `-m` ke editor khulta hai purana message dikha kar.
- Jo bhi abhi **staged** hai woh us amended commit mein mil jaata hai.

### 7. Prerequisites
- Kam se kam ek commit maujood ho.
- **CAUTION:** Woh commit **push na hui ho** (shared na ho) — warna history rewrite se problem (neeche warning).

### 8. Before Executing
```
Last commit: "feat: add stylehseet"   ← typo "stylehseet"
Aur hum ek bhoola hua about.html bhi isi commit mein daalna chahte hain.
```

### 9. Exact Terminal Command
```bash
# (optional) bhooli hui file stage karo
git add about.html

# message theek + staged file add
git commit --amend -m "feat: add stylesheet and about page"
```

### 10. Expected Terminal Output
```
[main c3d4e5f] feat: add stylesheet and about page
 Date: Mon Dec 29 10:15:00 2026 +0530
 2 files changed, 23 insertions(+)
 create mode 100644 style.css
 create mode 100644 about.html
```
> `c3d4e5f` = **nayi** illustrative SHA (amend se SHA badal jaata hai — important!).

### 11. After Executing
- Purani commit **gayab**, uski jagah ek nayi commit (naya SHA, theek message, extra file shaamil).
- History mein bas ek hi commit dikhta hai, dono "fix" aur original mila kar.

### 12. Internal Working
Git ek **bilkul nayi commit object** banata hai (purani ka content + jo staged tha + naya message) aur branch pointer ko us nayi commit par move kar deta hai. Purani commit orphan ho jaati hai (reflog mein kuch samay reh sakti hai). **Isliye SHA badal jaata hai.**

### 13. Visual Flow
```
BEFORE:  C1 ──► C2(typo)   ← HEAD
                 (amend)
AFTER:   C1 ──► C2'(fixed, naya SHA)   ← HEAD
         (purana C2 discard)
```

### 14. Command Variations
| Command | Kya karti hai |
|---------|---------------|
| `git commit --amend` | Editor khole, message + staged changes update |
| `git commit --amend -m "new"` | Seedha naya message |
| `git commit --amend --no-edit` | Message same rakho, sirf staged file add karo |

### 15. Real-World Use Case
Commit ke turant baad realize hua "ek file reh gayi" → `git add file && git commit --amend --no-edit`. Ya typo theek karna.

### 16. Common Mistakes
- **Push ho chuki commit ko amend karna** → remote se history diverge, teammates ke liye problem. Rule: **sirf un commits ko amend karo jo abhi push nahi hui.**
- Yeh sochna ki `--amend` naya commit banata hai — nahi, purana replace hota hai.

### 17. Troubleshooting
- Amend ke baad push reject (non-fast-forward) → agar sach mein zaroori ho aur aapka personal branch ho: `git push --force-with-lease` (careful, Module 19). Shared branch par avoid.
- Galti se amend kar diya? → `git reflog` se purani commit ka SHA dhoondo, `git reset --soft <old-sha>` (Module 12).

### 18. Best Practices
- `--amend` sirf **local, unpushed** commits par.
- Chhoti galti (typo, bhooli file) ke liye perfect; bade changes ke liye naya commit.

### 19. Student Practice
- **Easy:** Ek commit karo galat message ke saath, phir `git commit --amend -m "theek message"`.
- **Medium:** Ek file commit karna bhool jao, phir `git add` + `git commit --amend --no-edit` se usi commit mein daalo.
- **Challenging:** Amend se pehle aur baad `git log --oneline` se SHA compare karo — dekho SHA badal gaya.

### 20. Interview Preparation
- **Q1:** `--amend` kya karta hai? → Last commit ko replace (message + staged changes update).
- **Q2:** Amend ke baad SHA kyun badalta hai? → Nayi commit object banti hai, isliye naya hash.
- **Q3:** Pushed commit amend karni chahiye? → Nahi, history rewrite se collaborators ko problem.
- **Scenario:** Just committed, phir pata chala ek file reh gayi (abhi push nahi ki) → `git add file && git commit --amend --no-edit`.

### Output Format Block
```
COMMAND:            git commit --amend
PURPOSE:            Last commit ko replace (message ya staged file update)
WHY:                Turant hui galti (typo/bhooli file) saaf theek karna
SYNTAX:             git commit --amend [-m "new message"]
SYNTAX BREAKDOWN:   --amend = last commit modify; --no-edit = message same
BEFORE STATE:       Last commit typo + bhooli about.html
PRACTICAL DEMO:     git add about.html && git commit --amend -m "..."
EXPECTED OUTPUT:    [main c3d4e5f] ... (naya SHA)
AFTER STATE:        Purani commit replace, naya SHA
INTERNAL WORKING:   Nayi commit object + branch pointer move; SHA badalta
VARIATIONS:         -m, --no-edit
REAL-WORLD USE CASE:Bhooli file turant jodna
COMMON ERRORS:      Pushed commit amend karna (CAUTION)
BEST PRACTICES:     Sirf local unpushed commits
PRACTICE:           message fix, file add, SHA compare
INTERVIEW QUESTIONS:--amend kya, SHA kyun badla, pushed par
```

---

## COMMAND 5 — `git log`

### 1. Command Name
`git log`

### 2. Command Introduction
`git log` aapki **commit history** dikhata hai — latest se purani ki taraf, har commit ka SHA, author, date, aur message.

### 3. Why Do We Need This?
"Kya-kya kiya gaya, kab, kisne" — yeh sab jaanne ke liye. Debugging, review, aur project ka itihaas samajhne mein kaam aata hai.

### 4. Real-Life Analogy
Bank statement — har transaction (commit) ki date, amount, aur description ki list.

### 5. Command Syntax
```
git log
```

### 6. Syntax Breakdown
- `log` → history dikhao.
- Default: full detail, latest first, pager (`q` se bahar).

### 7. Prerequisites
Kam se kam ek commit ho.

### 8. Before Executing
```
Humne ab tak 3 commits banaye hain (style, about, homepage heading).
```

### 9. Exact Terminal Command
```bash
git log
```

### 10. Expected Terminal Output (illustrative)
```
commit c3d4e5f6a7b8c9d0e1f2a3b4c5d6e7f8a9b0c1d2 (HEAD -> main)
Author: Aryan Sharma <aryan@example.com>
Date:   Mon Dec 29 10:15:00 2026 +0530

    feat: add stylesheet and about page

commit b2c3d4e5f6a7b8c9d0e1f2a3b4c5d6e7f8a9b0c1
Author: Aryan Sharma <aryan@example.com>
Date:   Mon Dec 29 10:05:00 2026 +0530

    docs: add welcome heading to homepage

commit a1b2c3d4e5f6a7b8c9d0e1f2a3b4c5d6e7f8a9b0
Author: Aryan Sharma <aryan@example.com>
Date:   Mon Dec 29 09:50:00 2026 +0530

    init: first commit with index.html
```
> SHAs aur naam illustrative hain.

### 11. After Executing
Kuch change nahi — read-only. `q` dabakar pager se bahar aao.

### 12. Internal Working
Git `HEAD` se shuru karke parent-by-parent commit chain ko peeche follow karta hai aur har commit ka metadata dikhata hai.

### 13. Visual Flow
```
HEAD → c3d4e5f ──► b2c3d4e ──► a1b2c3d (first)
(log inhe latest→oldest dikhata hai)
```

### 14. Command Variations
| Command | Kya dikhata hai |
|---------|-----------------|
| `git log` | Full detail |
| `git log --oneline` | Ek line per commit (compact) |
| `git log --graph` | ASCII branch graph |
| `git log --stat` | Har commit mein kaunsi files + kitni lines badli |
| `git log -p` | Har commit ka poora diff |
| `git log -n 5` | Sirf last 5 commits |
| `git log --author="Aryan"` | Sirf us author ke commits |
| `git log --oneline --graph --all` | Saari branches ka graph (bahut popular) |

### 15. Real-World Use Case
Bug kab aaya dhoondhne ke liye, release notes banane ke liye, ya naye teammate ko project history samjhane ke liye.

### 16. Common Mistakes
- Pager mein phasna — `q` yaad rakho.
- `git log` ko remote ke saath confuse karna — yeh **local** history dikhata hai.

### 17. Troubleshooting
- **`fatal: your current branch 'main' does not have any commits yet`** → abhi koi commit nahi, pehle commit karo.

### 18. Best Practices
- Daily use ke liye `git log --oneline` alias bana lo.
- `--graph --oneline --all` branching samajhne ke liye best.

### 19. Student Practice
- **Easy:** `git log` chalao, `q` se bahar aao.
- **Medium:** `git log -n 2` se sirf last 2 commits dekho.
- **Challenging:** `git log --author="<your name>"` se apne commits filter karo.

### 20. Interview Preparation
- **Q1:** `git log` kya dikhata hai? → Commit history (SHA, author, date, message), latest first.
- **Q2:** Local ya remote history? → Local.
- **Q3:** Pager se kaise niklen? → `q`.
- **Scenario:** Pichle hafte ke commits dhoondhne hain ek author ke → `git log --author="..." --since="1 week ago"`.

### Output Format Block
```
COMMAND:            git log
PURPOSE:            Commit history (SHA/author/date/message) dikhana
WHY:                Project itihaas, debugging, review
SYNTAX:             git log
SYNTAX BREAKDOWN:   log = history; default full, latest first, pager
BEFORE STATE:       3 commits bane
PRACTICAL DEMO:     git log
EXPECTED OUTPUT:    commit <sha> / Author / Date / message (illustrative)
AFTER STATE:        Koi change nahi (read-only)
INTERNAL WORKING:   HEAD se parent chain follow
VARIATIONS:         --oneline, --graph, --stat, -p, -n, --author
REAL-WORLD USE CASE:Bug hunt, release notes, onboarding
COMMON ERRORS:      pager mein phasna (q)
BEST PRACTICES:     --oneline alias; --graph --all
PRACTICE:           log, -n 2, --author
INTERVIEW QUESTIONS:kya dikhata, local/remote, q
```

---

## COMMAND 6 — `git log --oneline`

### Quick 20-step
**Command:** `git log --oneline`
**Purpose:** Har commit ko **ek hi line** mein — short SHA + subject. Clean, scannable.
**Why:** Full log bada hota hai; quick overview ke liye yeh best.
**Analogy:** Bank statement ka "summary view" — ek line per transaction.
**Syntax:** `git log --oneline`
**Breakdown:** `--oneline` = `--pretty=oneline --abbrev-commit` ka shortcut (chhota SHA + subject).

**Before State:** 3 commits bane.
**Practical Demo:**
```bash
git log --oneline
```
**Expected Output (illustrative):**
```
c3d4e5f (HEAD -> main) feat: add stylesheet and about page
b2c3d4e docs: add welcome heading to homepage
a1b2c3d init: first commit with index.html
```
**After State:** Read-only, koi change nahi.
**Internal Working:** Wahi log, bas har commit ko ek line mein format karta hai (abbreviated SHA).
**Variations:** `--oneline --graph`, `--oneline -n 10`, `--oneline --all`.
**Real-World Use Case:** Sabse zyada daily-use log form; PR descriptions ke liye commit list.
**Common Errors:** Koi khaas nahi; agar khaali to commits hi nahi.
**Best Practices:** Alias banao: `git config --global alias.lg "log --oneline --graph --all"`.
**Practice:** (E) `git log --oneline`. (M) `--oneline -n 2`. (C) alias `lg` bana kar use karo.
**Interview:** `--oneline` kya karta hai? → Ek line per commit (short SHA + subject). Full `git log` se kyun better quick view? → Compact, scannable.

### Output Format Block
```
COMMAND:            git log --oneline
PURPOSE:            Ek line per commit (short SHA + subject)
WHY:                Quick scannable history
SYNTAX:             git log --oneline
SYNTAX BREAKDOWN:   --oneline = abbrev SHA + subject
BEFORE STATE:       3 commits
PRACTICAL DEMO:     git log --oneline
EXPECTED OUTPUT:    c3d4e5f (HEAD -> main) feat: ... (illustrative)
AFTER STATE:        Read-only
INTERNAL WORKING:   Log output ko one-line format
VARIATIONS:         --graph, -n, --all
REAL-WORLD USE CASE:Daily quick view, PR commit list
COMMON ERRORS:      -
BEST PRACTICES:     alias lg
PRACTICE:           oneline, -n 2, alias
INTERVIEW QUESTIONS:--oneline kya, kyun better quick view
```

---

## COMMAND 7 — `git log --graph`

### Quick 20-step
**Command:** `git log --graph`
**Purpose:** Commit history ko **ASCII graph** (lines aur `*`) ke saath dikhata hai — branches aur merges visually samajhne ke liye.
**Why:** Jab branches ho (Module 8+), text graph se dikhta hai kaun kahan se nikla aur kahan merge hua.
**Analogy:** Metro/train route map — kaunsi line kahan milti hai.
**Syntax:** `git log --graph`
**Breakdown:** `--graph` = left side par branch structure draw karo. Aam taur par `--oneline --all` ke saath.

**Before State:** Abhi sirf `main` par linear commits (branch Module 8 mein aayegi), to graph abhi seedhi line jaisa dikhega.
**Practical Demo:**
```bash
git log --oneline --graph --all
```
**Expected Output (illustrative, linear):**
```
* c3d4e5f (HEAD -> main) feat: add stylesheet and about page
* b2c3d4e docs: add welcome heading to homepage
* a1b2c3d init: first commit with index.html
```
**Expected Output (illustrative, branches ke saath — jaisa Module 9 mein dikhega):**
```
*   e5f6a7b (HEAD -> main) Merge branch 'feature'
|\
| * d4e5f6a feat: add contact form
* | c3d4e5f docs: update homepage
|/
* b2c3d4e init: base files
```
**After State:** Read-only.
**Internal Working:** Git commit DAG (directed graph) ko traverse karke ASCII art mein parent-child links draw karta hai.
**Variations:** `--graph --oneline --all` (gold standard), `--graph --decorate`.
**Real-World Use Case:** Branch-heavy projects mein "kya hua tha" samajhne ka sabse acha tareeka.
**Common Errors:** `--all` bhoolna → sirf current branch dikhegi, doosri branches nahi.
**Best Practices:** Hamesha `--oneline --all` ke saath use karo readability ke liye.
**Practice:** (E) `git log --graph --oneline`. (M) `--all` add karke difference dekho. (C) Module 9 ke baad merge ke graph ko interpret karo.
**Interview:** `--graph` kab useful? → Branches/merges visualize karne mein. `--all` kyun? → Saari branches dikhane ke liye.

### Output Format Block
```
COMMAND:            git log --graph
PURPOSE:            History ko ASCII branch-graph mein dikhana
WHY:                Branches/merges visually samajhna
SYNTAX:             git log --graph  (aksar --oneline --all ke saath)
SYNTAX BREAKDOWN:   --graph = branch structure draw karo
BEFORE STATE:       main par linear commits
PRACTICAL DEMO:     git log --oneline --graph --all
EXPECTED OUTPUT:    * c3d4e5f ... / merge ke saath |\ |/ (illustrative)
AFTER STATE:        Read-only
INTERNAL WORKING:   Commit DAG traverse + ASCII art
VARIATIONS:         --all, --decorate
REAL-WORLD USE CASE:Branch-heavy history samajhna
COMMON ERRORS:      --all bhoolna
BEST PRACTICES:     --oneline --all ke saath
PRACTICE:           graph, +all, merge interpret
INTERVIEW QUESTIONS:kab useful, --all kyun
```

---

## COMMAND 8 — `git log --stat`

### Quick 20-step
**Command:** `git log --stat`
**Purpose:** Har commit ke saath dikhata hai **kaunsi files badli aur kitni lines** add/remove hui (summary stats).
**Why:** Sirf message nahi, yeh bhi dekhna ki commit ne kitna/kya chhua — scope andaaza.
**Analogy:** Bill ke saath itemized breakdown — har cheez ka amount.
**Syntax:** `git log --stat`
**Breakdown:** `--stat` = har commit ke neeche changed-files summary + `+`/`-` count.

**Before State:** 3 commits bane.
**Practical Demo:**
```bash
git log --stat
```
**Expected Output (illustrative):**
```
commit c3d4e5f (HEAD -> main)
Author: Aryan Sharma <aryan@example.com>
Date:   Mon Dec 29 10:15:00 2026 +0530

    feat: add stylesheet and about page

 about.html | 15 +++++++++++++++
 style.css  |  3 +++
 2 files changed, 18 insertions(+)
```
**After State:** Read-only.
**Internal Working:** Har commit ka uske parent se diff nikaal kar sirf file names + line counts summarise karta hai (full diff nahi, jo `-p` deta hai).
**Variations:** `--stat` (summary), `--shortstat` (sirf total line), `-p` (full diff).
**Real-World Use Case:** Code review mein "is commit ne kitna area chhua" quickly dekhne ke liye.
**Common Errors:** `--stat` ko `-p` samajhna — `--stat` sirf counts, `-p` poora diff.
**Best Practices:** Scope check ke liye `--stat`; line-by-line review ke liye `-p`.
**Practice:** (E) `git log --stat`. (M) `--shortstat` se compare karo. (C) Kis commit ne sabse zyada lines badli, pata karo.
**Interview:** `--stat` kya dikhata hai? → Changed files + insertion/deletion counts per commit. `--stat` vs `-p`? → stat = summary, -p = full diff.

### Output Format Block
```
COMMAND:            git log --stat
PURPOSE:            Har commit mein changed files + line counts
WHY:                Commit ka scope/size samajhna
SYNTAX:             git log --stat
SYNTAX BREAKDOWN:   --stat = per-commit file+line summary
BEFORE STATE:       3 commits
PRACTICAL DEMO:     git log --stat
EXPECTED OUTPUT:    message + "2 files changed, 18 insertions(+)" (illustrative)
AFTER STATE:        Read-only
INTERNAL WORKING:   Parent se diff ka summary (counts)
VARIATIONS:         --shortstat, -p
REAL-WORLD USE CASE:Review mein scope check
COMMON ERRORS:      --stat vs -p confuse
BEST PRACTICES:     scope=stat, detail=-p
PRACTICE:           stat, shortstat, max-change commit
INTERVIEW QUESTIONS:kya dikhata, stat vs -p
```

---

## COMMAND 9 — `git show`

### 1. Command Name
`git show [commit]`

### 2. Command Introduction
`git show` ek **specific commit** ki poori detail dikhata hai — metadata (author, date, message) + us commit ka **full diff** (kya exactly badla).

### 3. Why Do We Need This?
`git log` list deta hai; `git show` ek commit ko **zoom-in** karke dikhata hai ki andar kya change hua.

### 4. Real-Life Analogy
Bank statement mein ek transaction par click karke uski poori detail dekhna.

### 5. Command Syntax
```
git show [commit-ish]
```

### 6. Syntax Breakdown
- `show` → detail + diff.
- `[commit-ish]` optional → SHA, `HEAD`, `HEAD~1`, tag, branch naam. Bina argument ke → **last commit (HEAD)**.

### 7. Prerequisites
Kam se kam ek commit ho; commit reference valid ho.

### 8. Before Executing
```
Hum last commit (feat: add stylesheet and about page) ki detail dekhna chahte hain.
```

### 9. Exact Terminal Command
```bash
git show
# ya specific:
git show c3d4e5f
# ya HEAD se peeche:
git show HEAD~1
```

### 10. Expected Terminal Output (illustrative)
```
commit c3d4e5f6a7b8c9d0e1f2a3b4c5d6e7f8a9b0c1d2 (HEAD -> main)
Author: Aryan Sharma <aryan@example.com>
Date:   Mon Dec 29 10:15:00 2026 +0530

    feat: add stylesheet and about page

diff --git a/style.css b/style.css
new file mode 100644
index 0000000..9a8b7c6
--- /dev/null
+++ b/style.css
@@ -0,0 +1,3 @@
+body {
+  font-family: sans-serif;
+}
diff --git a/about.html b/about.html
new file mode 100644
...
```
**After State:** Read-only.

### 11. After Executing
Kuch change nahi; `q` se pager bahar.

### 12. Internal Working
Git us commit object ko padhta hai, uska metadata dikhata hai, aur commit ke tree ko uske parent ke tree se diff karke changes dikhata hai.

### 13. Visual Flow
```
git show <commit>
   → metadata (author/date/message)
   → diff vs parent (poora change)
```

### 14. Command Variations
| Command | Kya dikhata hai |
|---------|-----------------|
| `git show` | Last commit (HEAD) detail + diff |
| `git show <sha>` | Us specific commit |
| `git show HEAD~2` | HEAD se 2 peeche |
| `git show <sha>:file` | Us commit ke time file ka content |
| `git show --stat <sha>` | Diff ke bajaye sirf stats |

### 15. Real-World Use Case
"Yeh bug kis commit se aaya" pata chalne par `git show <sha>` se exact change dekhna. Ya kisi file ka purana version dekhna `git show <sha>:index.html`.

### 16. Common Mistakes
- Galat ya chhota/ambiguous SHA dena.
- `git show` ko `git log` samajh lena — show = ek commit deep, log = list.

### 17. Troubleshooting
- **`fatal: ambiguous argument`** → SHA galat ya exist nahi; `git log --oneline` se sahi SHA copy karo.
- **`unknown revision`** → reference galat (typo in branch/tag).

### 18. Best Practices
- `git log --oneline` se SHA copy karke `git show <sha>` — reliable workflow.
- Purani file version chahiye to `git show <sha>:path/to/file`.

### 19. Student Practice
- **Easy:** `git show` se last commit ka diff dekho.
- **Medium:** `git log --oneline` se ek purana SHA lo, `git show <sha>` karo.
- **Challenging:** `git show HEAD~1:index.html` se ek commit purana file content dekho.

### 20. Interview Preparation
- **Q1:** `git show` vs `git log`? → show = ek commit ki full detail + diff; log = commits ki list.
- **Q2:** Bina argument `git show` kya dikhata? → Last commit (HEAD).
- **Q3:** Kisi purane commit ke time file ka content kaise? → `git show <sha>:file`.
- **Scenario:** Review mein ek specific commit ka exact change dekhna hai → `git show <sha>`.

### Output Format Block
```
COMMAND:            git show [commit]
PURPOSE:            Ek commit ki full detail + diff dikhana
WHY:                Ek commit ko zoom-in karke exact change dekhna
SYNTAX:             git show [commit-ish]
SYNTAX BREAKDOWN:   show = detail+diff; arg optional (default HEAD)
BEFORE STATE:       Last commit ki detail chahiye
PRACTICAL DEMO:     git show  /  git show c3d4e5f  /  git show HEAD~1
EXPECTED OUTPUT:    metadata + diff (illustrative)
AFTER STATE:        Read-only
INTERNAL WORKING:   Commit object padho + parent se diff
VARIATIONS:         <sha>, HEAD~n, <sha>:file, --stat
REAL-WORLD USE CASE:Bug source commit inspect, purana file version
COMMON ERRORS:      ambiguous/unknown revision
BEST PRACTICES:     log --oneline se SHA copy; <sha>:file for old version
PRACTICE:           show, show <sha>, HEAD~1:file
INTERVIEW QUESTIONS:show vs log, default HEAD, old file content
```

---

# 🧪 Module 6 — Practice Pack

## A) 5 MCQs
1. Acha commit subject kaunsa hai?
   a) `update`  b) `Added stuff and fixed things and css`  c) `feat: add responsive navbar`  d) `asdf`

2. `git commit -am "msg"` kaunsi files commit karta hai?
   a) Nayi (untracked) files bhi  b) Sirf already tracked (modified/deleted) files  c) Kuch nahi  d) Sirf nayi files

3. `git commit --amend` ke baad commit ka SHA?
   a) Same rehta hai  b) Badal jaata hai  c) Delete ho jaata hai  d) Do commit ban jaate hain

4. `git log --oneline` kya dikhata hai?
   a) Har commit ka full diff  b) Ek line per commit (short SHA + subject)  c) Sirf author list  d) Remote branches

5. `git show` bina argument kaunsa commit dikhata hai?
   a) Pehla commit  b) Last commit (HEAD)  c) Saare commits  d) Remote ka commit

## B) 3 Command-Based Exercises
1. `style.css` aur `about.html` ko ek commit mein save karo (message: `feat: add stylesheet and about page`).
2. `index.html` edit karke use `git commit -am` se commit karo (nayi file nahi, isliye `-am` chalega).
3. Pichli commit ke message mein typo theek karo `git commit --amend -m "..."` se, phir `git log --oneline` se verify karo.

## C) 2 Debugging Questions
1. Student: "Maine nayi file `contact.html` banayi aur `git commit -am 'add contact'` kiya, par commit mein woh file nahi aayi. Kyun aur kaise theek karun?"
2. Student: "Maine ek commit push kar di thi, phir `git commit --amend` se message badla, ab `git push` reject ho raha hai (non-fast-forward). Kya hua aur aage kya karna chahiye (safely)?"

## D) 1 Real-World Scenario
Aapne `student-portfolio` mein subah 3 kaam kiye: (1) `style.css` banayi, (2) `index.html` mein navbar add kiya, (3) ek typo fix kiya `about.html` mein. Aap chahte ho **3 alag, clean commits** — har ek ka Conventional Commits message. Batao kaunsi-kaunsi commands, kis order mein, aur teen messages kya honge.

## E) 1 Practical Assignment
`student-portfolio` mein:
1. `style.css` aur `about.html` ko ek commit mein save karo.
2. `index.html` mein ek heading add karke `git commit -am` se doosra commit.
3. Doosre commit ka message galat likho, phir `--amend` se theek karo.
4. `git log --oneline`, `git log --stat`, aur last commit par `git show` chalakar teeno ka output note karo.
5. Likho: `--amend` se pehle aur baad SHA kaise badla.

---

## ✅ Module 6 — Answer Key

**MCQs:** 1-c · 2-b · 3-b · 4-b · 5-b

**Command Exercises:**
1. `git add style.css about.html` → `git commit -m "feat: add stylesheet and about page"`
2. (edit index.html) → `git commit -am "feat: add navbar to homepage"`
3. `git commit --amend -m "feat: add navbar to homepage"` → `git log --oneline`

**Debugging:**
1. `-a` sirf **tracked** files auto-stage karta hai; `contact.html` nayi (untracked) thi, isliye skip ho gayi. Fix: `git add contact.html` phir `git commit -m "feat: add contact page"` (ya `git commit --amend` agar usi commit mein chahiye aur abhi push nahi hui).
2. Push ho chuki commit ko amend karne se local aur remote history **diverge** ho gayi (naya SHA vs remote ka purana). Isliye normal push reject. Safely: agar yeh aapki personal/feature branch hai aur koi aur use nahi kar raha, `git push --force-with-lease` (jo remote overwrite tabhi karega jab woh waisa hi ho jaisa aap expect karte ho). **Shared/main branch par amend/force avoid** — behtar hota ki ek naya "fix" commit banate.

**Scenario (model answer):**
Teen alag commits ke liye selective staging:
```
git add style.css
git commit -m "feat: add base stylesheet"

git add index.html
git commit -m "feat: add navbar to homepage"

git add about.html
git commit -m "fix: correct typo in about page"
```
Order koi bhi ho sakta hai; key yeh hai ki har commit mein sirf us kaam ki file stage ho (selective `git add`), taaki teen clean, focused commits banein.

**Assignment:** Checklist — (1) first commit mein 2 files, (2) `-am` se tracked file ka commit, (3) `--amend` se message theek, (4) teeno log/show outputs note hue, (5) SHA change before/after amend documented.

---

> **Next Module (7):** Ab hum seekhenge ki kuch files ko Git se jaan-boojh kar kaise **ignore** karte hain (`.gitignore`), taaki `node_modules/`, `.env`, log files galti se commit na ho — aur galti se track ho gayi file ko `git rm --cached` se kaise hataate hain.
