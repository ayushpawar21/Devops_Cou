# Module 8 — Branch Management (Level 3)

> Project: **`student-portfolio`** | Language: **Simple Hinglish** | Framework: [TEACHING-FRAMEWORK.md](../TEACHING-FRAMEWORK.md)

---

## Is module ki shuruaat mein repo ka state (Continuity)

Pichhle modules (L1–L2) complete karne ke baad hamara `student-portfolio` repo aisa hai — sab kuch `main` branch par commit ho chuka hai:

```
student-portfolio/
├── .gitignore        (committed)
├── index.html        (committed)
├── style.css         (committed)
└── about.html        (committed)
```

Git state:
```
$ git log --oneline
f3a9c21 (HEAD -> main) Add about page
b7e4d18 Add gitignore for node_modules and logs
9c1a7f5 Add styling with style.css
2d5b3e0 Add homepage index.html
```

> SHAs illustrative hain (real repo mein alag honge). Branch sirf ek: `main`.

---

# Part A — CONCEPTS pehle (branching samajhna)

Commands se pehle 4 cheezein dil se samajh lo: **commit**, **branch**, **pointer**, aur **HEAD**. Yeh poore branching ki neev hai.

## 1. Branch kya hai?

Branch ek **alag line of development** hai. Socho ek kitaab likh rahe ho. Main story `main` branch hai. Ab aap ek "alternate ending" try karna chahte ho — bina original story ko bigaade. Toh aap ek copy nikaal kar us par kaam karte ho. Yeh copy hi **branch** hai.

Technically Git mein branch koi bhaari copy nahi hai — branch sirf ek **chhota pointer (45-byte file)** hai jo ek commit ko point karta hai. Isi liye Git mein branch banana **turant (instant)** hota hai.

## 2. Commit, pointer aur branch pointer

Har commit ek snapshot hai aur usme ek parent commit ka reference hota hai. Commits ek chain banate hain:

```
2d5b3e0  →  9c1a7f5  →  b7e4d18  →  f3a9c21
(oldest)                              (newest)
```

Branch (`main`) us chain ke **sabse naye commit** ko point karta hai:

```
            main
              │
              ▼
2d5b3e0 → 9c1a7f5 → b7e4d18 → f3a9c21
```

Jab aap naya commit karte ho, `main` pointer **aage khisak** jaata hai naye commit par. Branch "move" karti hai, commits fixed rehte hain.

## 3. HEAD kya hai?

**HEAD** ek special pointer hai jo batata hai ki "abhi main kaunsi branch par hoon / kaunse commit par khada hoon". Normal haalat mein HEAD kisi branch ko point karta hai, aur woh branch commit ko:

```
HEAD → main → f3a9c21
```

Matlab: "Main `main` branch par hoon, aur `main` abhi `f3a9c21` par hai."

Jab aap doosri branch par jaate ho, sirf HEAD move karta hai:

```
HEAD → feature/contact-page → f3a9c21
```

## 4. main branch vs feature branch

| Cheez | `main` branch | feature branch (jaise `feature/contact-page`) |
|-------|---------------|-----------------------------------------------|
| Role | Stable, production-ready code | Naye kaam/experiment ke liye |
| Kab banti | Repo ke saath (default) | Jab naya feature shuru karte ho |
| Rule | Isme seedha tabahi mat karo | Yahan freely experiment karo |
| Baad mein | — | Kaam ready hone par `main` mein merge |

**Golden idea:** feature branch par kaam karo, `main` ko hamesha "chalne waali" halat mein rakho. Agar experiment bigad gaya, branch delete kar do — `main` safe rehta hai.

## 5. Branching ka pura visual (hum kya banayenge)

Is module ke end tak hum `feature/contact-page` branch banayenge aur usme `contact.html` add karenge:

```
                               feature/contact-page
                                         │
                                         ▼
main: … → b7e4d18 → f3a9c21 → a1b2c3d (Add contact page)
                        ▲
                       main
```

Dono branch f3a9c21 tak same the; uske baad alag ho gaye (diverge). Merge Module 9 mein karenge.

---

# Part B — COMMANDS (20-step framework ke saath)

---

## COMMAND 1 — `git branch` (saari local branches dekhna)

```
COMMAND:            git branch
PURPOSE:            Repo ki saari LOCAL branches list karta hai, aur current branch par * (star) laga deta hai.
WHY:                Branch banane/switch karne se pehle ye jaanna zaroori hai ki abhi kaunsi branches maujood hain aur hum kahan khade hain.
SYNTAX:             git branch
SYNTAX BREAKDOWN:   git = tool | branch = branch management subcommand | (koi argument nahi = list mode)
BEFORE STATE:       Repo mein sirf ek branch "main". HEAD -> main.
PRACTICAL DEMO:     cd student-portfolio
                    git branch
EXPECTED OUTPUT:    * main
AFTER STATE:        Kuch change nahi hua — ye READ-ONLY command hai. Sirf list dikhti hai. (* = current branch)
INTERNAL WORKING:   Git .git/refs/heads/ folder mein har branch ki ek file rakhta hai. `git branch` un files ko list karta hai aur HEAD (.git/HEAD) dekh kar current wali par * lagata hai.
VARIATIONS:         git branch                → local branches
                    git branch -a             → local + remote branches (neeche COMMAND 2)
                    git branch -r             → sirf remote branches
                    git branch -v             → har branch ke aage last commit SHA + message
                    git branch --merged       → jo branches current mein merge ho chuki
                    git branch --no-merged    → jo abhi merge nahi hui
REAL-WORLD USE CASE:Developer kaam shuru karne se pehle `git branch` chala kar confirm karta hai ki galti se main par to nahi hai.
COMMON ERRORS:      "fatal: not a git repository" → aap git repo folder ke andar nahi ho. Pehle cd karo repo mein.
BEST PRACTICES:     Koi bhi branch-related kaam karne se pehle ek baar `git branch` chala lo — orientation ke liye.
PRACTICE:           Easy: apne repo mein git branch chala kar current branch pehchaano.
                    Medium: git branch -v chala kar har branch ka last commit note karo.
                    Challenging: git branch --no-merged ka output samjhao — ye kya batata hai?
INTERVIEW QUESTIONS:Q1: git branch output mein * kya hai? A: Current (checked-out) branch ka marker.
                    Q2: git branch kya naya branch banata hai? A: Nahi, bina argument ke ye sirf list karta hai; naam dene par banata hai.
                    Q3 (scenario): Aapko sirf remote branches dekhni hain, kaunsa flag? A: git branch -r.
```

### Before → Command → Output → After → Why (quick recap)
- **BEFORE:** Ek hi branch `main`.
- **COMMAND:** `git branch`
- **OUTPUT:** `* main`
- **AFTER:** Kuch badla nahi (read-only).
- **WHY:** Hamesha pata hona chahiye hum kahan khade hain, warna galat branch par commit ho jaata hai.

---

## COMMAND 2 — `git branch -a` (local + remote branches dekhna)

```
COMMAND:            git branch -a
PURPOSE:            Saari branches dikhata hai — local bhi aur remote-tracking bhi (origin/main waghera).
WHY:                Team projects mein doosron ki banayi branches remote par hoti hain. -a se poora picture milta hai.
SYNTAX:             git branch -a
SYNTAX BREAKDOWN:   git branch = branch subcommand | -a = --all (local + remote-tracking dono)
BEFORE STATE:       Repo abhi local-only ho sakta hai (abhi GitHub se connect nahi kiya — woh Module 10 mein hoga).
PRACTICAL DEMO:     git branch -a
EXPECTED OUTPUT:    * main
                    (Note: abhi koi remote connect nahi hai, isliye sirf local branch dikhegi. GitHub jodne ke baad aisa dikhega:)
                    # * main
                    #   remotes/origin/main
                    #   remotes/origin/feature/contact-page
AFTER STATE:        Kuch change nahi — read-only.
INTERNAL WORKING:   Local branches .git/refs/heads/ se, remote-tracking branches .git/refs/remotes/ se aati hain. -a dono folders ko list karta hai.
VARIATIONS:         -a (all) · -r (sirf remote) · plain (sirf local). Note: remote wali tab aati hain jab git fetch/clone se woh refs aa chuki hon.
REAL-WORLD USE CASE:Team member clone karke `git branch -a` chalata hai taaki dekhe kaunsi feature branches server par pehle se hain.
COMMON ERRORS:      "remotes/origin/..." dikhna chahiye par nahi dikh rahi → pehle `git fetch` karo; tabhi remote refs update hoti hain.
BEST PRACTICES:     Remote ke saath kaam karte waqt fetch ke baad -a chala kar confirm karo ki kaunsi branches available hain.
PRACTICE:           Easy: git branch aur git branch -a output ka farak likho.
                    Medium: samjhao "remotes/origin/main" ka matlab kya hai.
                    Challenging: Agar -a sirf local dikha raha hai to kya kaaran ho sakte hain (2 reasons)?
INTERVIEW QUESTIONS:Q1: -a aur -r mein farak? A: -a local+remote dono, -r sirf remote-tracking.
                    Q2: remotes/origin/main kya hai? A: Remote ki main branch ka local snapshot (remote-tracking branch).
                    Q3 (scenario): Nayi remote branch dikh nahi rahi, kya karein? A: git fetch chalao, phir git branch -a.
```

---

## COMMAND 3 — `git switch -c` (nayi branch banao AUR us par chale jaao) ⭐

> Ye module ka sabse important step hai — yahin hum `feature/contact-page` banayenge.

```
COMMAND:            git switch -c feature/contact-page
PURPOSE:            Ek nayi branch banata hai AUR usi waqt HEAD ko us par le jaata hai (create + switch, ek saath).
WHY:                Naya kaam (contact page) main ko chhue bina alag branch par karna hai. Ye modern, clean tarika hai.
SYNTAX:             git switch -c <nayi-branch-ka-naam>
SYNTAX BREAKDOWN:   git switch = modern branch-switch command | -c = --create (nayi branch banao) | feature/contact-page = branch ka naam
BEFORE STATE:       HEAD -> main -> f3a9c21. Sirf main branch maujood.
PRACTICAL DEMO:     git switch -c feature/contact-page
EXPECTED OUTPUT:    Switched to a new branch 'feature/contact-page'
AFTER STATE:        Nayi branch ban gayi jo f3a9c21 (same commit as main) ko point karti hai. Ab HEAD -> feature/contact-page.
                    git branch ab dikhayega:
                    #   main
                    # * feature/contact-page
INTERNAL WORKING:   Git do kaam karta hai: (1) .git/refs/heads/feature/contact-page file banata hai jisme current commit SHA (f3a9c21) likha hota hai. (2) .git/HEAD ko update karta hai -> "ref: refs/heads/feature/contact-page". Working files badalti nahi kyunki dono branch abhi same commit par hain.
VISUAL FLOW:
                           HEAD
                             │
                             ▼
                    feature/contact-page
                             │
                    main ──→ f3a9c21
                             ▲
                            main
                    (dono pointer abhi same commit par)
VARIATIONS:         git switch -c <name>             → nayi branch current commit se
                    git switch -c <name> <start>     → nayi branch kisi khaas commit/branch se
                    git switch -C <name>             → agar branch pehle se hai to reset kar do (careful!)
REAL-WORLD USE CASE:Har naya feature/bugfix start karte waqt: git switch -c feature/login, git switch -c bugfix/navbar waghera.
COMMON ERRORS:      "fatal: a branch named 'x' already exists" → naam pehle se hai; doosra naam lo ya git switch x (bina -c) karke us par jaao.
BEST PRACTICES:     Branch naam descriptive rakho: feature/..., bugfix/..., hotfix/.... Spaces mat do; slash/dash use karo.
PRACTICE:           Easy: feature/contact-page branch banao aur git branch se confirm karo.
                    Medium: git switch -c test-branch main banao — ye main se start kyun hoti hai, samjhao.
                    Challenging: -c aur -C ka farak demo karo (safe tarike se).
INTERVIEW QUESTIONS:Q1: switch -c kya karta hai? A: Nayi branch create + usi par switch.
                    Q2: switch -c aur sirf branch <name> mein farak? A: branch <name> sirf banata hai (switch nahi karta); switch -c banata + switch dono.
                    Q3 (scenario): Feature branch kis commit se shuru hoti hai? A: Jis commit par aap abhi ho (jab tak start-point na do).
```

### Before → Command → Output → After → Why
- **BEFORE:** `HEAD -> main -> f3a9c21`, sirf `main`.
- **COMMAND:** `git switch -c feature/contact-page`
- **OUTPUT:** `Switched to a new branch 'feature/contact-page'`
- **AFTER:** Nayi branch bani (f3a9c21 par), `HEAD -> feature/contact-page`.
- **WHY:** Ab contact page ka kaam isolated branch par hoga; `main` safe rahega.

---

## Ab branch par contact.html add karo (continuity kaam)

Branch par aa gaye, ab asli kaam:

```
$ git switch -c feature/contact-page
Switched to a new branch 'feature/contact-page'

$ touch contact.html          # (Windows: ni contact.html / ya editor se banao)
# ... contact.html mein content likho (Contact Us form) ...

$ git add contact.html

$ git commit -m "Add contact page"
[feature/contact-page a1b2c3d] Add contact page
 1 file changed, 10 insertions(+)
 create mode 100644 contact.html
```

Ab state:
```
                               HEAD
                                 │
                                 ▼
                         feature/contact-page
                                 │
                                 ▼
main: … → f3a9c21 ─────────→ a1b2c3d (Add contact page)
             ▲
            main
```

`main` abhi bhi `f3a9c21` par hai (usme contact.html NAHI hai). `feature/contact-page` aage badh gaya `a1b2c3d` par. **Isko merge Module 9 mein karenge.**

> Tip: `git switch main` karke `ls` chalaoge to contact.html dikhega hi nahi — kyunki woh file sirf feature branch ke commit mein hai. Ye branch isolation ka proof hai.

---

## COMMAND 4 — `git switch` (existing branch par jaana)

```
COMMAND:            git switch main
PURPOSE:            Pehle se bani kisi branch par HEAD le jaata hai (working directory us branch ke commit jaisi ban jaati hai).
WHY:                Branches ke beech aana-jaana — jaise feature se wapas main par.
SYNTAX:             git switch <existing-branch-name>
SYNTAX BREAKDOWN:   git switch = switch command | main = jis branch par jaana hai (pehle se existing)
BEFORE STATE:       HEAD -> feature/contact-page -> a1b2c3d. Working dir mein contact.html maujood.
PRACTICAL DEMO:     git switch main
EXPECTED OUTPUT:    Switched to branch 'main'
AFTER STATE:        HEAD -> main -> f3a9c21. Working directory f3a9c21 jaisi ho gayi → contact.html gayab (kyunki woh commit sirf feature branch mein hai).
INTERNAL WORKING:   Git .git/HEAD ko "ref: refs/heads/main" set karta hai, phir working directory ko main ke commit (f3a9c21) ke tree jaisa bana deta hai. Uncommitted changes ho to pehle warn/rok sakta hai.
VISUAL FLOW:        HEAD: feature/contact-page  ──git switch main──►  HEAD: main
VARIATIONS:         git switch -            → pichhli branch par wapas (toggle)
                    git switch -c <name>    → banao + switch (COMMAND 3)
                    git switch --detach <commit> → kisi commit par detached HEAD (padhne ke liye)
REAL-WORLD USE CASE:Feature par kaam karte-karte urgent bug aaya → git switch main, fix, phir git switch - se wapas feature par.
COMMON ERRORS:      "error: Your local changes ... would be overwritten by checkout/switch" → pehle commit karo ya git stash karo, phir switch.
                    "fatal: invalid reference: xyz" → branch exist nahi karti; naam check karo / -c lagao.
BEST PRACTICES:     Switch karne se pehle git status clean rakho. Zaroori ho to stash karke switch karo.
PRACTICE:           Easy: feature se main par switch karke ls se contact.html ki gayabi confirm karo.
                    Medium: git switch - do baar chala kar toggle behaviour samjhao.
                    Challenging: Uncommitted change rakh kar switch try karo, error padho, stash se solve karo.
INTERVIEW QUESTIONS:Q1: switch karne par uncommitted changes ka kya hota hai? A: Conflict ho to Git rok deta hai; clean/compatible ho to saath le jaata hai.
                    Q2: git switch - kya karta hai? A: Pichhli branch par wapas (last-used).
                    Q3 (scenario): main par aane par feature ki file gayab kyun? A: Woh file sirf feature branch ke commit mein hai, main ke commit mein nahi.
```

---

## COMMAND 5 — `git checkout` (purana multi-purpose command)

```
COMMAND:            git checkout <branch-name>
PURPOSE:            Puraana (legacy) command jo branch switch, file restore, aur nayi branch banana — sab karta tha.
WHY:                Samajhna zaroori hai kyunki lakhs purane tutorials, StackOverflow answers aur legacy projects isi ka use karte hain.
SYNTAX:             git checkout <branch-name>              (branch switch)
                    git checkout -b <new-branch>            (banao + switch)
                    git checkout -- <file>                  (file ke changes wapas laao)
SYNTAX BREAKDOWN:   checkout = legacy command | -b = nayi branch banao | -- <file> = file restore mode
BEFORE STATE:       HEAD -> main. feature/contact-page exist karti hai.
PRACTICAL DEMO:     git checkout feature/contact-page
EXPECTED OUTPUT:    Switched to branch 'feature/contact-page'
AFTER STATE:        HEAD -> feature/contact-page (bilkul git switch jaisa hi result).
INTERNAL WORKING:   Branch-name diya to switch ki tarah HEAD update; -b diya to create+switch; -- <file> diya to us file ko index/commit se restore. Ek hi command ke teen kaam — isi "overloading" ki wajah se beginners confuse hote the.
VARIATIONS:         git checkout <branch>        = git switch <branch>
                    git checkout -b <new>        = git switch -c <new>
                    git checkout -- <file>       = git restore <file>   (modern)
                    git checkout <commit>        = detached HEAD
REAL-WORLD USE CASE:Legacy codebase ya purane CI scripts mein abhi bhi git checkout dikhta hai — padhna/samajhna aana chahiye.
COMMON ERRORS:      "error: pathspec 'xyz' did not match" → branch/file naam galat hai.
                    Galti se git checkout <file> chala kar uncommitted changes gaayab kar dena → file reset ho jaati hai (warn: destructive).
BEST PRACTICES:     Naye kaam mein git switch (branch ke liye) aur git restore (file ke liye) use karo — zyada clear aur safe. checkout sirf tab jab legacy ho.
PRACTICE:           Easy: git checkout main se switch karo, output compare karo git switch se.
                    Medium: git checkout -b demo-branch banao, phir git branch se confirm.
                    Challenging: git checkout -- <file> aur git restore <file> ko aapas mein map karo.
INTERVIEW QUESTIONS:Q1: switch/restore kyun aaye jab checkout tha? A: checkout overloaded tha (3 kaam); confuse karta tha, isliye Git 2.23 mein usko switch (branch) aur restore (file) mein tod diya.
                    Q2: git checkout -b X ka modern version? A: git switch -c X.
                    Q3 (scenario): Tutorial mein checkout, aapke notes mein switch — galat kaunsa? A: Dono valid; checkout legacy, switch modern — result same.
```

---

## COMMAND 6 — `git branch -d` (safely branch delete karna)

```
COMMAND:            git branch -d feature/contact-page
PURPOSE:            Ek branch ko SAFELY delete karta hai — sirf tab jab uska kaam already merge ho chuka ho.
WHY:                Merge ho jaane ke baad feature branch ka pointer bekaar hai; clutter hata kar repo saaf rakhte hain.
SYNTAX:             git branch -d <branch-name>
SYNTAX BREAKDOWN:   git branch = branch subcommand | -d = --delete (safe delete) | branch-name = jise hatana hai
BEFORE STATE:       feature/contact-page main mein merge HO CHUKI hai (ye normally Module 9 ke merge ke baad). HEAD -> main (apni hi branch delete nahi kar sakte).
PRACTICAL DEMO:     git switch main
                    git branch -d feature/contact-page
EXPECTED OUTPUT:    Deleted branch feature/contact-page (was a1b2c3d).
AFTER STATE:        Branch pointer hat gaya. Commits safe hain (kyunki merge ke baad woh main ki history mein aa chuke). git branch ab feature/contact-page nahi dikhayega.
INTERNAL WORKING:   Git .git/refs/heads/feature/contact-page file delete karta hai. Pehle check karta hai ki us branch ke commits current branch (ya kisi branch) mein merged hain — agar nahi, to -d MANA kar deta hai (data loss se bachane ke liye).
VARIATIONS:         git branch -d <name>   → safe delete (merged hona zaroori)
                    git branch -D <name>   → force delete (COMMAND 7, merged ho ya na ho)
                    git branch -d b1 b2    → ek saath kai branch delete
REAL-WORLD USE CASE:Feature ka PR merge hone ke baad developer apni local feature branch -d se delete karta hai (housekeeping).
COMMON ERRORS:      "error: The branch 'x' is not fully merged." → us branch ke commits kahin merge nahi hue; -d refuse karega. Agar sach me chhodna hai to -D, warna pehle merge karo.
                    "error: Cannot delete branch 'x' checked out at ..." → aap usi branch par ho; pehle doosri branch par switch karo.
BEST PRACTICES:     Default -d hi use karo — ye safety net hai. -D sirf jab aap sure ho ki kaam chahiye hi nahi.
PRACTICE:           Easy: ek dummy branch banao, merge kiye bina -d try karo, error padho.
                    Medium: merge ke baad feature branch -d se delete karo.
                    Challenging: -d ne kyun roka, aur usko "fully merged" kaise banayein — samjhao.
INTERVIEW QUESTIONS:Q1: -d aur -D ka farak? A: -d safe (merged ho tabhi); -D force (bina check ke).
                    Q2: Branch delete karne par uske commits delete ho jaate hain? A: Agar merged hain to history mein rehte; agar unmerged the aur -D kiya to woh orphan ho jaate (reflog se kuch time recover ho sakta hai).
                    Q3 (scenario): Apni current branch delete karne par? A: Git mana karega; pehle doosri branch par switch karo.
```

---

## COMMAND 7 — `git branch -D` (force delete — careful ⚠️)

```
COMMAND:            git branch -D experiment-fail
PURPOSE:            Branch ko ZABARDASTI (force) delete karta hai, chahe uska kaam merge hua ho ya nahi.
WHY:                Jab koi experiment/feature chhodna ho jo kabhi merge nahi hoga, to -d refuse karega; -D se hatao.
SYNTAX:             git branch -D <branch-name>
SYNTAX BREAKDOWN:   git branch = subcommand | -D = --delete --force (= force delete) | branch-name = jise zabardasti hatana hai
BEFORE STATE:       experiment-fail branch par kuch unmerged commits hain jo chahiye hi nahi. HEAD -> main (doosri branch par ho).
PRACTICAL DEMO:     git switch main
                    git branch -D experiment-fail
EXPECTED OUTPUT:    Deleted branch experiment-fail (was 7f8e9d0).
AFTER STATE:        Branch pointer gaya. Uske unmerged commits ab kisi branch se reachable nahi (orphan) — reflog/GC tak hi recover possible.
INTERNAL WORKING:   -D wahi delete karta hai jo -d, bas "fully merged?" wala safety check SKIP kar deta hai. Isliye data loss ka risk hai.
VARIATIONS:         -D = -d --force (ek hi cheez ke do roop).
REAL-WORLD USE CASE:"Spike"/throwaway experiment branch jo fail ho gaya — team usko -D se saaf kar deti hai.
COMMON ERRORS:      Galti se zaroori branch -D kar dena → commits orphan. Fix: turant git reflog dekho, SHA se git branch <name> <sha> karke recover karo (jaldi karo, GC se pehle).
BEST PRACTICES:     -D se pehle do baar socho: "Kya is branch ka kaam sach me chahiye nahi?" Confirm karne ko git log <branch> ek baar dekh lo.
PRACTICE:           Easy: dummy branch par ek commit karo, -d se delete fail karwao, phir -D se karo.
                    Medium: -D ke baad git reflog mein khoya commit dhoondo.
                    Challenging: Orphan commit ko nayi branch bana kar recover karo.
INTERVIEW QUESTIONS:Q1: -D kab use karte ho? A: Jab unmerged branch pakka chhodni ho.
                    Q2: -D ke baad recovery possible? A: Haan, thodi der ke liye — git reflog se SHA le kar branch recreate; GC ke baad mushkil.
                    Q3 (scenario): -d "not fully merged" bol raha, kaam sach me chahiye nahi — kya karein? A: git branch -D <name>.
```

---

# Part C — Zaroori Comparisons

## `git switch` vs `git checkout` (modern vs purana)

| Baat | `git switch` (modern, Git 2.23+) | `git checkout` (legacy) |
|------|----------------------------------|-------------------------|
| Kaam | SIRF branch switch/create | Branch switch + file restore + commit checkout — sab |
| Clarity | Clear, ek kaam | Overloaded — beginners confuse |
| Nayi branch | `git switch -c <name>` | `git checkout -b <name>` |
| File wapas laana | ye nahi karta → `git restore` | `git checkout -- <file>` |
| Recommendation | ✅ Naye kaam mein use karo | Legacy/tutorials mein dikhega, samajhna zaroori |

**Yaad rakho:** `switch -c`  =  `checkout -b`  (dono "banao + jaao"). Git ne 2.23 mein checkout ko tod kar `switch` (branch) + `restore` (file) banaya taaki confusion khatam ho.

## `git branch -d` vs `git branch -D` (safe vs force)

| Baat | `-d` (safe) | `-D` (force) |
|------|-------------|--------------|
| Full form | `--delete` | `--delete --force` |
| Merged check | Karta hai; unmerged ho to REFUSE | Skip — bina check delete |
| Risk | Low (safety net) | High (data loss ho sakta) |
| Kab | Normal housekeeping (merge ke baad) | Throwaway/failed branch chhodna |

**Rule of thumb:** Pehle hamesha `-d`. Agar Git roke aur aapko pakka pata hai kaam chahiye nahi, tab `-D`.

---

# Part D — Module 8 Practice Pack

### A) 5 MCQs
1. `git branch` ke output mein `*` kya darshata hai?
   a) Deleted branch  b) Current branch  c) Remote branch  d) Merged branch
2. Nayi branch banane + us par switch karne ka modern command?
   a) `git branch -new`  b) `git checkout <name>`  c) `git switch -c <name>`  d) `git switch <name>`
3. `git switch -c X` ka legacy equivalent kya hai?
   a) `git branch -d X`  b) `git checkout -b X`  c) `git checkout X`  d) `git restore X`
4. Kaunsa command branch tabhi delete karega jab woh merged ho?
   a) `git branch -D`  b) `git branch --force`  c) `git branch -d`  d) `git delete`
5. HEAD normally kisko point karta hai?
   a) Direct ek file ko  b) Staging area ko  c) Current branch ko (jo commit ko point karti hai)  d) Remote ko

### B) 3 Command Exercises
1. Apne `student-portfolio` mein `feature/contact-page` branch banao aur confirm karo ki aap usi par ho.
2. `contact.html` add + commit karo feature branch par; phir `main` par switch karke `ls` se dikhao ki wahan file nahi hai.
3. Ek dummy branch `temp-test` banao, usme bina kuch kiye `main` par wapas aao, phir `temp-test` ko `-d` se delete karo.

### C) 2 Debugging Questions
1. Aap `git branch -d feature/login` chalate ho aur milta hai: `error: The branch 'feature/login' is not fully merged.` — iska matlab kya hai aur 2 safe options kya hain?
2. `git switch main` par error aata hai: `Your local changes to 'index.html' would be overwritten by checkout.` — kyun ho raha hai aur kaise solve karoge?

### D) 1 Real-World Scenario
Aap `feature/contact-page` par kaam kar rahe ho, tabhi team lead bolta hai `main` par ek urgent typo fix chahiye abhi. Aapke uncommitted changes feature par hain. Step-by-step batao kaise urgent fix karke wapas feature par safely aaoge.

### E) 1 Practical Assignment
`student-portfolio` mein `feature/gallery-page` branch banao, usme `gallery.html` add + commit karo, `main` par switch karke dono branches ke beech `ls` ka farak screenshot/note karo, phir `git branch -v` ka output likho. (Delete abhi mat karo — Module 9 mein merge karenge.)

---

## ✅ ANSWER KEY — Module 8

**MCQs:** 1-b · 2-c · 3-b · 4-c · 5-c

**Command Exercises:**
1. `git switch -c feature/contact-page` → `git branch` (output mein `* feature/contact-page`).
2. `touch contact.html` → `git add contact.html` → `git commit -m "Add contact page"` → `git switch main` → `ls` (contact.html nahi dikhega).
3. `git switch -c temp-test` → `git switch main` (ya `git switch -`) → `git branch -d temp-test` → Output: `Deleted branch temp-test (was <sha>).`

**Debugging:**
1. Matlab: `feature/login` ke commits abhi kisi branch mein merge nahi hue, isliye `-d` data loss se bachane ke liye refuse kar raha hai. Safe options: (a) pehle us branch ko merge karo (`git switch main; git merge feature/login`) phir `-d`; ya (b) agar kaam sach me chahiye nahi to `git branch -D feature/login` (force).
2. Kyun: `index.html` mein uncommitted changes hain jo switch par overwrite ho jaate; Git rok deta hai. Solve: ya to `git add . && git commit -m "wip"` karo, ya `git stash` se changes side mein rakho — phir `git switch main` chalega; baad mein `git stash pop` se wapas.

**Scenario:**
1. `git stash` (feature ke uncommitted changes safe) → 2. `git switch main` → 3. typo fix → `git add . && git commit -m "Fix typo"` → 4. `git switch -` (wapas feature par) → 5. `git stash pop` (ruke hue changes wapas). (Alternative: commit kar do stash ki jagah.)

**Assignment:** Evaluation — `feature/gallery-page` bani, `gallery.html` commit hui, `main` par woh file absent, `git branch -v` mein dono branches aur unke last commit SHA+message dikhein.

---

> **Next → Module 9 (Merging):** Ab tak humne `feature/contact-page` banayi aur usme kaam kiya. Agle module mein ise `main` mein merge karenge — fast-forward bhi dekhenge, aur ek asli conflict bana kar step-by-step resolve bhi karenge.
