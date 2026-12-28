# Module 9 — Merging (Level 3)

> Project: **`student-portfolio`** | Language: **Simple Hinglish** | Framework: [TEACHING-FRAMEWORK.md](../TEACHING-FRAMEWORK.md)

---

## Is module ki shuruaat mein repo ka state (Continuity)

Module 8 ke baad hamara repo aisa hai — `main` stable, aur ek feature branch jisme `contact.html` ka kaam ho chuka:

```
                               feature/contact-page
                                         │
                                         ▼
main: … → b7e4d18 → f3a9c21 ────────→ a1b2c3d (Add contact page)
                        ▲
                       main
```

Files:
- `main` par: `.gitignore`, `index.html`, `style.css`, `about.html`
- `feature/contact-page` par: upar sab + `contact.html`

```
$ git branch
  feature/contact-page
* main          # (abhi hum main par hain)
```

> SHAs illustrative. Is module mein hum (1) feature ko main mein merge karenge, (2) jaan-boojh kar ek conflict banayenge aur usse resolve karenge.

---

# Part A — CONCEPTS pehle (merging samajhna)

## 1. Merge kya hai?

Merge ka matlab: **do branches ke kaam ko jod kar ek bana dena.** feature branch par jo naye commits hue, unhe `main` ki history mein laana. Git khud dono branches ko compare karke "combine" karta hai.

Real-life analogy: Do log ek document ke alag-alag paragraph likhte hain apni-apni copy mein. Merge = dono ke paragraph ek final document mein jod dena.

## 2. Do tarah ke merge

Git do situation mein do tarah se merge karta hai:

### (a) Fast-forward merge (seedhi line)
Jab `main` ne branch banne ke baad **koi naya commit nahi** kiya, matlab main aur feature ke beech history "straight line" hai. Git bas `main` pointer ko aage feature waale commit tak **khiska** deta hai. Koi naya "merge commit" nahi banta.

```
PEHLE:
main                       feature/contact-page
  │                               │
  ▼                               ▼
f3a9c21 ───────────────────→ a1b2c3d

FAST-FORWARD ke BAAD (main bas aage khisak gaya):
                        main + feature
                               │
                               ▼
f3a9c21 ───────────────────→ a1b2c3d
```

### (b) Three-way merge (do line milti hain)
Jab branch banne ke baad **dono** branches ne apne-apne naye commit kiye (history diverge ho gayi), to Git sirf pointer nahi khisak sakta. Woh teen commits dekhta hai —
1. dono ka **common ancestor** (jahan se alag hue),
2. `main` ka latest,
3. feature ka latest —
aur ek **naya "merge commit"** banata hai jiske **do parents** hote hain.

```
          main
            │
            ▼
… → f3a9c21 → c4d5e6f ─────┐
       │                    │ (merge commit, 2 parents)
       └──→ a1b2c3d ───────► M9x8y7z  ← main (merge ke baad)
                 ▲
          feature/contact-page
```

> "Three-way" isliye: Git teen points (ancestor + do tips) ko dekh kar combine karta hai.

## 3. Merge conflict kya hai?

Jab three-way merge mein **dono branches ne ek hi file ki ek hi line alag-alag badli** ho, to Git confuse ho jaata hai — "kiski line rakhun?" Ye **merge conflict** hai. Git khud decide nahi karta; woh ruk jaata hai aur **aapse** poochta hai.

Conflict sirf tab jab same jagah par do alag changes takrayein. Alag-alag files ya alag lines automatically merge ho jaati hain — koi conflict nahi.

## 4. Conflict markers (`<<<<<<<`, `=======`, `>>>>>>>`)

Conflict hone par Git us file mein **markers** daal deta hai taaki aap dono versions dekh sako:

```
<<<<<<< HEAD
yeh current branch (main) ki line hai
=======
yeh aane waali branch (feature) ki line hai
>>>>>>> feature/contact-page
```

Marker ka matlab:
- `<<<<<<< HEAD` → yahan se **current branch** (jahan merge kar rahe, yaani main) ka version shuru.
- `=======` → **divider** (upar wala = mera, neeche wala = unka).
- `>>>>>>> feature/contact-page` → **incoming branch** ka version yahan khatam.

**Resolve karna = in markers ko hatao** aur file ko woh final shakal do jo aap chahte ho (mera / unka / dono ka mix), phir add + commit.

## 5. Full picture — hum kya karenge

1. Pehle **fast-forward merge**: `feature/contact-page` ko `main` mein merge (seedha case).
2. Phir ek naya conflict scenario: `main` aur ek doosri branch dono `index.html` ki **same line** badlenge → conflict → markers → resolve → commit.

---

# Part B — COMMANDS (20-step framework ke saath)

---

## COMMAND 1 — `git merge` (fast-forward case) ⭐

```
COMMAND:            git merge feature/contact-page
PURPOSE:            Di gayi branch (feature/contact-page) ke commits ko CURRENT branch (main) mein jod deta hai.
WHY:                Feature ka kaam ready hai; ab use stable main mein laana hai taaki contact.html main ki history ka hissa ban jaaye.
SYNTAX:             git merge <branch-jise-laana-hai>
SYNTAX BREAKDOWN:   git merge = merge command | feature/contact-page = source branch (iska kaam current branch mein aayega). Current branch = jahan aap khade ho (yahan main).
PREREQUISITES:      (1) Aap TARGET branch par ho (git switch main). (2) Working tree clean ho (git status). (3) feature branch mein commits ho chuke hon.
BEFORE STATE:       HEAD -> main -> f3a9c21. feature/contact-page -> a1b2c3d. main ne branch banne ke baad koi naya commit NAHI kiya → straight line.
PRACTICAL DEMO:     git switch main
                    git status            # clean hona chahiye
                    git merge feature/contact-page
EXPECTED OUTPUT:    Updating f3a9c21..a1b2c3d
                    Fast-forward
                     contact.html | 10 ++++++++++
                     1 file changed, 10 insertions(+)
                     create mode 100644 contact.html
AFTER STATE:        main pointer aage khisak kar a1b2c3d par aa gaya. Ab main par bhi contact.html maujood. feature/contact-page bhi a1b2c3d par (dono same).
INTERNAL WORKING:   Git dekhta hai ki main (f3a9c21) feature (a1b2c3d) ka DIRECT ancestor hai — beech mein koi divergence nahi. Isliye "fast-forward" karta hai: sirf .git/refs/heads/main ko a1b2c3d par set kar deta hai. Koi naya merge commit nahi banta.
VISUAL FLOW:
                    PEHLE:  f3a9c21(main) ──→ a1b2c3d(feature)
                    BAAD:   f3a9c21 ──→ a1b2c3d(main, feature)   ← main aage khisak gaya
VARIATIONS:         git merge <branch>           → default (FF ho sake to FF, warna three-way)
                    git merge --no-ff <branch>   → hamesha merge commit banao (COMMAND 2)
                    git merge --ff-only <branch> → sirf FF ho to merge, warna fail (safety)
                    git merge --squash <branch>  → saare commits ek mein daba kar laao (no merge commit)
REAL-WORLD USE CASE:Choti personal feature branch ka kaam main mein laana — FF se history straight aur saaf rehti hai.
COMMON ERRORS:      "fatal: not something we can merge" → branch naam galat hai.
                    "merge: ... - not something we can merge" ya "Already up to date." → kuch merge karne ko hai hi nahi / branch already merged.
                    "error: Your local changes would be overwritten by merge" → pehle commit/stash karo.
BEST PRACTICES:     Merge se pehle hamesha (1) sahi branch par ho confirm karo, (2) git status clean rakho, (3) merge ke baad git log --oneline --graph se verify karo.
PRACTICE:           Easy: feature/contact-page ko main mein FF-merge karo, output mein "Fast-forward" dhoondo.
                    Medium: merge ke baad git log --oneline par main aur feature dono same commit par dikhao.
                    Challenging: git merge --ff-only kab fail hoga, ek example socho.
INTERVIEW QUESTIONS:Q1: Fast-forward merge kab hota hai? A: Jab target branch (main) source ka direct ancestor ho — beech mein koi naya commit nahi.
                    Q2: FF merge mein merge commit banta hai? A: Nahi, sirf pointer aage khisakta hai.
                    Q3 (scenario): "Already up to date." ka matlab? A: Source branch ke saare commits pehle se current branch mein hain.
```

### Before → Command → Output → After → Why
- **BEFORE:** `main -> f3a9c21`, `feature -> a1b2c3d` (straight line).
- **COMMAND:** `git switch main` → `git merge feature/contact-page`
- **OUTPUT:** `Fast-forward` + `contact.html | 10 ++++++++++`
- **AFTER:** `main` ab `a1b2c3d` par; `contact.html` main par aa gaya.
- **WHY:** Feature ka kaam ab stable main ka hissa — koi extra merge commit nahi, history saaf.

---

## COMMAND 2 — `git merge --no-ff` (hamesha merge commit banao)

```
COMMAND:            git merge --no-ff feature/contact-page
PURPOSE:            Fast-forward possible hone par bhi ZABARDASTI ek naya merge commit banata hai.
WHY:                History mein saaf dikhe ki "yahan ek feature branch merge hui thi" — team/audit ke liye useful.
SYNTAX:             git merge --no-ff <branch>
SYNTAX BREAKDOWN:   git merge = merge | --no-ff = "no fast-forward" (FF mat karo, merge commit banao) | branch = source
PREREQUISITES:      Target branch par ho, clean tree. (Yeh FF-case ko three-way jaisa commit banane par majboor karta hai.)
BEFORE STATE:       main -> f3a9c21, feature -> a1b2c3d (FF possible tha, par hum no-ff chahte hain).
PRACTICAL DEMO:     git switch main
                    git merge --no-ff feature/contact-page -m "Merge feature/contact-page into main"
EXPECTED OUTPUT:    Merge made by the 'ort' strategy.
                     contact.html | 10 ++++++++++
                     1 file changed, 10 insertions(+)
                     create mode 100644 contact.html
AFTER STATE:        Ek naya MERGE commit bana (do parents: f3a9c21 aur a1b2c3d). main us merge commit par. History branch-y rehti hai (FF ki tarah straight nahi).
INTERNAL WORKING:   --no-ff ke saath Git FF skip karke naya commit object banata hai jiske do parents hote hain. Isse history mein feature ka "merge bubble" permanent dikhta hai.
VISUAL FLOW:
                    f3a9c21 ───────────────┐
                        │                   ▼
                        └→ a1b2c3d ───→  Mabc999 (merge commit, main)
VARIATIONS:         default merge (FF jab ho sake) vs --no-ff (hamesha commit) vs --ff-only (sirf FF).
REAL-WORLD USE CASE:Teams (GitHub "Create a merge commit") --no-ff pasand karti hain — feature ki boundary history mein dikhti hai, revert aasaan.
COMMON ERRORS:      -m na dene par editor khul sakta hai merge message ke liye → message likh kar save+close karo (vim: :wq).
BEST PRACTICES:     Team policy follow karo: short-lived personal branch → FF theek; shared/feature branch → --no-ff zyada traceable.
PRACTICE:           Easy: --no-ff se merge karke git log --oneline --graph mein merge commit dekho.
                    Medium: FF merge aur --no-ff merge ke graph ka farak likho.
                    Challenging: --no-ff kyun revert-friendly hai, samjhao.
INTERVIEW QUESTIONS:Q1: --no-ff kya karta hai? A: FF skip karke hamesha merge commit banata hai.
                    Q2: --no-ff kyun use karte? A: History mein feature boundary + aasaan revert ke liye.
                    Q3 (scenario): default merge straight line de raha, aapko merge commit chahiye — flag? A: --no-ff.
```

> **Note (continuity):** Is course mein hum aage `main` par simple **fast-forward** waala result maan kar chalenge (COMMAND 1). `--no-ff` ko samajhne ke liye dikhaya — aap dono mein se koi bhi try kar sakte ho.

---

# Part C — REAL CONFLICT SCENARIO (step-by-step) 🔥

Ab sabse important part: jaan-boojh kar ek **conflict** banate hain aur poori tarah resolve karte hain. Dono branches `index.html` ki **same line** badlenge.

### Step 0 — Setup: ek nayi branch jo index.html badlegi

Maan lo `index.html` ki ek line abhi aisi hai (main par):

```html
<h1>Welcome to My Portfolio</h1>
```

Ek nayi branch banao jo isko badlegi:

```
$ git switch main
Switched to branch 'main'

$ git switch -c feature/hero-title
Switched to a new branch 'feature/hero-title'
```

`index.html` mein line badlo → `<h1>Welcome to My Awesome Portfolio</h1>`, phir commit:

```
$ git add index.html
$ git commit -m "Update hero title to Awesome Portfolio"
[feature/hero-title 5e6f7a8] Update hero title to Awesome Portfolio
 1 file changed, 1 insertion(+), 1 deletion(-)
```

### Step 1 — main par WAHI line alag tarah badlo (yahin conflict bunega)

```
$ git switch main
Switched to branch 'main'
```

`index.html` ki wahi line main par badlo → `<h1>Welcome to My Professional Portfolio</h1>`, commit:

```
$ git add index.html
$ git commit -m "Update hero title to Professional Portfolio"
[main c4d5e6f] Update hero title to Professional Portfolio
 1 file changed, 1 insertion(+), 1 deletion(-)
```

Ab dono branches ne **ek hi line** do alag tarah badli → history diverge:

```
                     feature/hero-title
                            │
                            ▼
… → a1b2c3d ──────────→ 5e6f7a8   (line: "Awesome")
        │
        └────────────→ c4d5e6f   (line: "Professional")
                            ▲
                           main
```

### Step 2 — Merge chalao → CONFLICT aayega

```
$ git switch main          # (pehle se main par hain)

$ git merge feature/hero-title
```

**Expected output (conflict):**
```
Auto-merging index.html
CONFLICT (content): Merge conflict in index.html
Automatic merge failed; fix conflicts and then commit the result.
```

Git ruk gaya. Status dekho:

```
$ git status
On branch main
You have unmerged paths.
  (fix conflicts and run "git commit")
  (use "git merge --abort" to abort the merge)

Unmerged paths:
  (use "git add <file>..." to mark resolution)
	both modified:   index.html

no changes added to commit (use "git add" and/or "git commit -a")
```

### Step 3 — index.html kholo → conflict markers dekho

Git ne file ke andar aise markers daal diye:

```html
<<<<<<< HEAD
<h1>Welcome to My Professional Portfolio</h1>
=======
<h1>Welcome to My Awesome Portfolio</h1>
>>>>>>> feature/hero-title
```

Padho:
- `<<<<<<< HEAD` se `=======` tak = **main (current) ka version** → "Professional".
- `=======` se `>>>>>>> feature/hero-title` tak = **feature (incoming) ka version** → "Awesome".

### Step 4 — Resolve karo (markers hatao, final line decide karo)

Aapke paas 3 choice hain: sirf main, sirf feature, ya dono ka mix. Maan lo hum **dono ko mila kar** ek final title chahte hain. Markers poori tarah hata do aur file ko aisa bana do:

```html
<h1>Welcome to My Awesome Professional Portfolio</h1>
```

> ⚠️ Zaroori: `<<<<<<<`, `=======`, `>>>>>>>` — teeno lines **poori tarah hatni** chahiye. Agar galti se koi marker reh gaya to woh literally HTML mein chala jaayega aur page tootega.

### Step 5 — Resolved file ko stage karo

```
$ git add index.html

$ git status
On branch main
All conflicts fixed but you are still merging.
  (use "git commit" to conclude merge)

Changes to be committed:
	modified:   index.html
```

`both modified` ab hat gaya → conflict resolve mark ho gaya.

### Step 6 — Merge commit banao (commit karo)

```
$ git commit -m "Merge feature/hero-title: combine hero title wording"
[main 9x8y7z0] Merge feature/hero-title: combine hero title wording
```

> Note: conflict wale (three-way) merge mein hamesha ek **merge commit** banta hai — isme do parents hote hain (main ka c4d5e6f + feature ka 5e6f7a8).

### Step 7 — Verify

```
$ git log --oneline --graph
*   9x8y7z0 (HEAD -> main) Merge feature/hero-title: combine hero title wording
|\
| * 5e6f7a8 (feature/hero-title) Update hero title to Awesome Portfolio
* | c4d5e6f Update hero title to Professional Portfolio
|/
* a1b2c3d Add contact page
* f3a9c21 Add about page
...
```

`index.html` ab final merged line rakhta hai. Conflict khatam. 🎉

---

## COMMAND 3 — `git merge --abort` (merge beech mein cancel karo)

```
COMMAND:            git merge --abort
PURPOSE:            Chal rahe (conflicted) merge ko poori tarah cancel karke repo ko merge se PEHLE waali halat mein wapas le aata hai.
WHY:                Conflict dekh kar lage "abhi nahi", ya galti se merge shuru ho gaya — to bina gadbad ke safe exit.
SYNTAX:             git merge --abort
SYNTAX BREAKDOWN:   git merge = merge command | --abort = chal rahe merge ko rollback karo
PREREQUISITES:      Ek merge "in progress" hona chahiye (conflict ke beech, abhi commit nahi kiya). Warna ye command fail karega.
BEFORE STATE:       git merge feature/hero-title ke baad CONFLICT aa chuka, index.html mein markers hain, abhi commit nahi kiya.
PRACTICAL DEMO:     git merge --abort
EXPECTED OUTPUT:    (koi output nahi — success par chup-chaap return karta hai)
AFTER STATE:        Merge cancel. index.html waapas merge-se-pehle waali (main ki c4d5e6f) halat mein. Markers gaayab. git status clean. HEAD -> main jaisa tha.
INTERNAL WORKING:   Merge start hone par Git MERGE_HEAD aur original state (ORIG_HEAD) yaad rakhta hai. --abort us saved state se working tree + index ko restore karke MERGE_HEAD hata deta hai — jaise merge hua hi na ho.
VARIATIONS:         git merge --abort   → poora cancel (merge se pehle waala state)
                    git merge --quit    → merge state chhodo par files aur index ko haath mat lagao (advanced)
                    git reset --merge   → purana tarika (--abort recommended)
REAL-WORLD USE CASE:Conflict bada/uljha lage, abhi time nahi → --abort karke baad mein shaanti se merge karne aate hain.
COMMON ERRORS:      "fatal: There is no merge to abort (MERGE_HEAD missing)." → koi merge chal hi nahi raha (ya aap already commit kar chuke). Agar commit ho gaya to abort nahi — tab git reset/revert.
                    Agar merge se pehle uncommitted changes the, to unke restore ko le kar edge-cases ho sakte — isliye merge se pehle clean tree best hai.
BEST PRACTICES:     Merge se PEHLE git status clean rakho → --abort tab 100% safe. Abort cancel karta hai, "resolve" nahi — resolve karna ho to markers theek karke add+commit.
PRACTICE:           Easy: conflict banao, phir --abort karke git status se clean confirm karo.
                    Medium: --abort ke baad index.html padho — kaunsa version bacha (main wala), samjhao.
                    Challenging: Commit ho jaane ke baad --abort kyun fail karega aur tab kya use karein?
INTERVIEW QUESTIONS:Q1: --abort kab chalta hai? A: Sirf jab merge in-progress ho (commit se pehle).
                    Q2: Commit ke baad galat merge undo kaise? A: --abort nahi; git revert -m 1 <merge-sha> (ya reset, caution ke saath).
                    Q3 (scenario): Conflict aaya par abhi solve nahi karna — safe exit? A: git merge --abort.
```

---

# Part D — Zaroori Comparisons & Summary

## Fast-forward vs Three-way merge

| Baat | Fast-forward | Three-way |
|------|--------------|-----------|
| Kab | Target branch, source ka direct ancestor (straight line) | Dono branches ne diverge kiya (dono mein naye commits) |
| Merge commit? | Nahi — bas pointer khisakta | Haan — naya merge commit (2 parents) |
| Conflict? | Kabhi nahi (kuch takraata hi nahi) | Ho sakta hai (same jagah do change) |
| History | Straight, saaf | Branch-y (bubble) |
| Force commit | `--no-ff` se merge commit bana sakte | Hamesha commit banta |

## Conflict resolve karne ke 6 steps (yaad rakho)
1. `git merge <branch>` → `CONFLICT` message.
2. `git status` → kaunsi file `both modified`.
3. File kholo → `<<<<<<<  =======  >>>>>>>` markers dekho.
4. Final content decide karo, **saare markers hatao**.
5. `git add <file>` → resolved mark.
6. `git commit` → merge commit ban gaya. Verify `git log --oneline --graph`.

(Beech mein chhodna ho: `git merge --abort`.)

---

# Part E — Module 9 Practice Pack

### A) 5 MCQs
1. Fast-forward merge mein naya merge commit banta hai?
   a) Haan hamesha  b) Nahi, pointer khisakta hai  c) Sirf conflict par  d) Sirf --no-ff par
2. `=======` marker kya darshata hai?
   a) Conflict end  b) Current branch start  c) Do versions ke beech divider  d) File end
3. Three-way merge commit ke kitne parents hote hain?
   a) 0  b) 1  c) 2  d) 3
4. Conflict ke beech merge cancel karne ka command?
   a) `git reset`  b) `git merge --abort`  c) `git branch -D`  d) `git revert`
5. Conflict kab aata hai?
   a) Alag-alag files badalne par  b) Dono branches ek hi line alag badlein  c) Har merge par  d) FF merge par
6. `<<<<<<< HEAD` ke neeche kiska version hota hai?
   a) Incoming branch  b) Common ancestor  c) Current branch (jahan merge kar rahe)  d) Remote

### B) 3 Command Exercises
1. `feature/contact-page` ko `main` mein merge karo aur output mein "Fast-forward" confirm karo.
2. `feature/hero-title` banao jo `index.html` ki ek line badle; main par wahi line alag badlo; merge karke conflict laao.
3. Upar wale conflict ko resolve karke `git add` + `git commit` karo, phir `git log --oneline --graph` se merge commit dikhao.

### C) 2 Debugging Questions
1. Merge ke baad `git status` keh raha `both modified: index.html` aur page HTML mein `<<<<<<< HEAD` dikh raha browser mein — kya galti hui aur kaise theek karein?
2. Aap `git merge --abort` chalate ho par milta hai `fatal: There is no merge to abort (MERGE_HEAD missing).` — iske 2 possible kaaran batao.

### D) 1 Real-World Scenario
Aapne `feature/hero-title` ko `main` mein merge kiya, conflict aaya. Dekhne par lagta hai feature wala change hi galat tha aur abhi merge nahi karna. Aap kya karoge taaki main pehle jaisa safe ho jaaye, aur baad mein sahi version aaraam se la sako? Step-by-step likho.

### E) 1 Practical Assignment
`student-portfolio` mein: (1) `feature/contact-page` ko main mein merge karo. (2) `feature/footer` banao jo `index.html` ke footer wali line badle, aur main par bhi wahi line alag badlo. (3) Merge karke conflict laao, markers dikhao, dono ka mix bana kar resolve + commit karo. (4) `git log --oneline --graph` ka final output note karo. (5) Merged feature branch ko `git branch -d` se delete karo.

---

## ✅ ANSWER KEY — Module 9

**MCQs:** 1-b · 2-c · 3-c · 4-b · 5-b · 6-c

**Command Exercises:**
1. `git switch main` → `git merge feature/contact-page` → output mein `Fast-forward` + `contact.html | ...`.
2. `git switch -c feature/hero-title` → line edit → `git add index.html && git commit -m "..."` → `git switch main` → wahi line alag edit → `git add index.html && git commit -m "..."` → `git merge feature/hero-title` → `CONFLICT (content): Merge conflict in index.html`.
3. File kholo → saare `<<<<<<< ======= >>>>>>>` markers hata kar final line banao → `git add index.html` → `git commit -m "Merge ..."` → `git log --oneline --graph` mein merge commit (do parent, `|\` graph).

**Debugging:**
1. Galti: conflict resolve karte waqt markers poori tarah hatae nahi gaye — `<<<<<<< HEAD` jaisa text file mein reh gaya aur commit ho gaya. Fix: `index.html` kholo, bache hue markers aur extra version lines hatao, sahi final content rakho → `git add index.html` → `git commit --amend` (ya naya commit) → browser refresh.
2. Kaaran: (a) koi merge chal hi nahi raha (conflict nahi tha / already resolve+commit ho chuka) — tab abort karne ko kuch nahi; (b) aap merge ko already `git commit` se conclude kar chuke ho, isliye MERGE_HEAD hat gaya — ab undo ke liye `git revert -m 1 <merge-sha>` (ya caution se reset) use karo.

**Scenario:**
1. Conflict ke beech ho to turant `git merge --abort` → main waapas merge-se-pehle (c4d5e6f) safe halat mein, markers gaayab, `git status` clean. Baad mein: feature branch ka galat change theek karke (us branch par naya commit), phir dobaara `git switch main && git merge feature/hero-title` karke shaanti se resolve. (Agar galti se commit ho chuka tha to `git revert -m 1 <merge-sha>`.)

**Assignment:** Evaluation — (1) contact-page FF-merge hua, (2) footer branch + main dono ne same line badli, (3) merge par `CONFLICT` aaya, markers dikhe, resolve ke baad `git add`+`git commit` se merge commit bana, (4) `git log --oneline --graph` mein merge bubble (`|\`) dikhe, (5) `git branch -d feature/footer` → `Deleted branch feature/footer (was <sha>).`

---

> **Aapne Level 3 ka core (branching + merging) complete kiya!** Ab tak: feature branch banana, switch karna, merge (FF + three-way), aur conflict resolution — sab aa gaya. **Next → Module 10 (GitHub):** `student-portfolio` ko GitHub par le jaayenge — remote repo, push, pull.
