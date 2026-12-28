# MODULE 14 — Rebase (Level 4: Advanced Git)

> **Project continuity:** Is module mein hum apne `student-portfolio` repo ki ek **messy feature branch** (`feature/contact-form`) ko interactive rebase se saaf karenge, phir usse `main` par merge karne layak banayenge. Commit history already rich hai (M1–M13 ke commits), isliye yahan hum sirf feature branch ke 4 ulte-seedhe commits ko ek clean commit mein convert karenge.

> ⚠️ **History-rewriting module:** Rebase commit history ko **dobara likhta hai** (naye SHAs bante hain). Isliye har destructive step se pehle warning di gayi hai. Ek **Golden Rule** hai — _"shared/public history ko kabhi rebase mat karo"_ — jise hum neeche detail mein samjhenge.

---

## Module ka Map

| # | Command | Kaam |
|---|---------|------|
| 1 | `git rebase <base>` | Branch ke commits ko naye base par dobara lagana |
| 2 | `git rebase -i <base>` | Interactive — pick / reword / squash / fixup / drop / edit |
| 3 | `git rebase --continue` | Conflict solve karke rebase aage badhana |
| 4 | `git rebase --abort` | Rebase cancel karke purani state wapas |
| 5 | `git rebase --skip` | Current problematic commit chhod kar aage |
| — | **Merge vs Rebase** | Deep comparison + before/after graphs |
| — | **Squash example** | 4 commits → 1 clean commit |

---

## Pehle: Merge vs Rebase — Gehrai se Samjho

Branch ka kaam khatam hone ke baad usse `main` ke saath jodne ke **do tarike** hain: **merge** aur **rebase**. Dono ka result alag history banata hai.

### Setup (dono examples ke liye same shuruaat)

Maan lo `main` aage badh gaya hai (do naye commits `E`, `F`) aur humne `feature` branch `C` se nikali thi, jisme humne `X`, `Y` commits kiye:

```
          X---Y   feature
         /
A---B---C---E---F   main
```

### Option 1 — MERGE (`git merge feature` main par)

Merge ek **naya merge commit `M`** banata hai jo dono histories ko jodta hai. Purane commits jyun ke tyun rehte hain.

**AFTER (merge):**
```
          X-------Y
         /         \
A---B---C---E---F---M   main
```
- History **sach bolti hai**: dono lines dikhti hain, `M` kehta hai "yahan feature mila".
- Graph thoda **tedha-medha** (non-linear) dikhta hai.
- `X`, `Y` ke SHAs **nahi badalte** — safe for shared branches.

### Option 2 — REBASE (`git rebase main` feature par)

Rebase feature ke commits (`X`, `Y`) ko utha kar `main` ke **latest commit (`F`) ke upar dobara apply** karta hai. Naye commits `X'`, `Y'` bante hain (naye SHAs, kyunki unka parent badal gaya).

**AFTER (rebase):**
```
A---B---C---E---F---X'---Y'   feature   (ab fast-forward merge ready)
```
- History **ekdum seedhi (linear)** — padhne mein aasaan.
- `X'`, `Y'` **naye commits** hain — purane `X`, `Y` ki jagah. SHA badal gaya.
- Merge commit nahi banta → clean.

### Side-by-side Table

| Pehlu | Merge | Rebase |
|-------|-------|--------|
| History shape | Non-linear (branches dikhti hain) | Linear (seedhi line) |
| Naya commit | Haan — merge commit `M` | Nahi — par commits **re-create** hote hain |
| SHA badalta? | Nahi | Haan (X → X') |
| Original history | Preserve | Rewrite |
| Conflict | Ek baar (merge ke time) | Har re-applied commit par aa sakta |
| Shared branch par safe? | Haan | **Nahi** (Golden Rule) |
| "Kya sach mein hua" | Dikhta hai | Chhup jaata hai (idealized) |
| `git log --graph` | Jhaadi jaisi | Saaf sidha |

### 🏆 THE GOLDEN RULE OF REBASE

> **"Jo history aapne push kar di hai aur jise doosre log use kar rahe hain (shared/public), usse KABHI rebase mat karo."**

**Kyun?** Rebase purane commits ko **naye SHAs** se replace karta hai. Agar aapka saathi purane commits ke upar kaam kar raha tha, to rebase + force-push ke baad uski history aapki history se **match nahi karegi** → duplicate commits, bade conflicts, aur team ka maatham. 

**Simple niyam:**
- ✅ Rebase karo: **apni local, private branch** jo abhi tak kisi aur ke paas nahi gayi.
- ❌ Rebase mat karo: `main`, `develop`, ya koi bhi branch jisko doosron ne pull kiya ho.

---

## COMMAND 1 — `git rebase`

```
COMMAND:            git rebase main
PURPOSE:            Current branch ke commits ko doosre base (yahan main) ke latest commit ke upar dobara lagana.
WHY:                Feature branch ko main ke latest kaam ke saath "up to date" karne ke liye — bina merge commit banaye, seedhi history ke saath.
SYNTAX:             git rebase <base-branch>
SYNTAX BREAKDOWN:   git rebase = command; <base-branch> = jis branch ke upar apne commits rakhne hain (naya base).
BEFORE STATE:       feature branch C se nikli; main aage E,F tak gaya. feature par X,Y commits hain.
PRACTICAL DEMO:     git switch feature  →  git rebase main
EXPECTED OUTPUT:    (neeche)
AFTER STATE:        feature ke X,Y ab F ke upar X',Y' ban gaye. Linear history.
INTERNAL WORKING:   Git C..feature ke commits ko patch (diff) banata hai, feature ko base (F) par reset karta hai, phir ek-ek patch dobara apply karta hai.
VARIATIONS:         git rebase --onto, git rebase -i, git pull --rebase
REAL-WORLD USE CASE:PR kholne se pehle apni feature branch ko updated main par rebase karna taaki clean, conflict-free PR bane.
COMMON ERRORS:      Conflicts; shared branch rebase karna; beech mein abort bhool jaana.
BEST PRACTICES:     Sirf local branch; pehle commit karo ya stash karo; backup branch bana lo.
```

### 2. Command Introduction
`git rebase` aapki branch ke commits ko utha kar kisi doosre commit (base) ke upar **dobara chipka** deta hai. Soch lo jaise aapne apni branch ki "neev" hi badal di.

### 3. Why Do We Need This?
Jab aap feature par kaam kar rahe the, tab `main` par doosre logon ne naya code daal diya. Aapki branch "purani" ho gayi. Rebase se aap apne commits ko main ke **sabse naye** commit ke upar la sakte ho — bina ganda merge commit banaye.

### 4. Real-Life Analogy
Aap building ki **5th floor** par ghar bana rahe the, par neeche building wale ne **2 nayi floors** add kar di. Rebase = aapke ghar ko uthaa kar nayi top floor par rakh dena, taaki wo building ke latest structure ke upar bane.

### 7. Prerequisites
- Working directory **clean** ho (uncommitted changes nahi, warna pehle commit/stash karo).
- Aap us branch par ho jise rebase karna hai.

### 8. Before Executing — `student-portfolio` state
```
          X---Y   feature/contact-form
         /
...--C---E---F   main
```

### 9–10. Exact Command + Output
```bash
git switch feature/contact-form
git rebase main
```
```
Successfully rebased and updated refs/heads/feature/contact-form.
```
> (SHAs illustrative honge, e.g. `X' = 7d2f9a1 — illustrative`.)

### 11. After Executing
```
...--C---E---F---X'---Y'   feature/contact-form
```
Ab `main` par wapas jaake `git merge feature/contact-form` ek **fast-forward** hoga (koi merge commit nahi).

### 12. Internal Working (beginner → deep)
1. Git nikalta hai: feature par kaunse commits hain jo main par nahi (`main..feature` = X, Y).
2. In commits ki **patch files** (diffs) yaad kar leta hai.
3. feature pointer ko `main` (F) par le jaata hai (reset).
4. Ab X ka patch F ke upar apply → X' banta hai. Phir Y ka patch X' ke upar → Y'.
5. Har re-applied commit ka **naya SHA** banta hai kyunki parent aur timestamp badal gaye.

### 14. Command Variations
| Command | Kaam |
|---------|------|
| `git rebase main` | main ke upar current branch |
| `git rebase --onto newbase oldbase` | Commits ko ek specific jagah transplant karna |
| `git pull --rebase` | fetch + rebase (merge commit ke bina pull) |
| `git rebase -i <base>` | Interactive (agli command) |

### 16. Common Mistakes
- Uncommitted changes ke saath rebase shuru karna.
- Shared branch rebase karke force-push (Golden Rule toot gaya).
- Conflict aane par ghabra kar terminal band kar dena — use `--abort`.

### 17. Troubleshooting
- **"cannot rebase: You have unstaged changes"** → `git stash` ya `git commit` pehle.
- Conflict aaya → file theek karo, `git add`, phir `git rebase --continue`.
- Sab gadbad → `git rebase --abort`.

### 18. Best Practices
- Rebase se pehle safety backup: `git branch backup-contact-form`.
- Sirf un commits par jo abhi push nahi hue.

---

## COMMAND 2 — `git rebase -i` (Interactive Rebase) 🌟

> ⚠️ **WARNING:** Interactive rebase history ko rewrite karta hai (naye SHAs). Sirf **local, un-pushed** commits par use karo. Pehle backup branch bana lo: `git branch backup-contact-form`.

```
COMMAND:            git rebase -i HEAD~4
PURPOSE:            Aakhri kuch commits ko editor mein khol kar unhe reorder / combine / rename / delete karna.
WHY:                Messy feature branch (chhote-chhote "wip", "fix typo" commits) ko ek saaf, meaningful commit mein badalna PR se pehle.
SYNTAX:             git rebase -i <base>        # e.g. HEAD~4 ya ek commit SHA
SYNTAX BREAKDOWN:   -i = interactive; <base> = us commit ke BAAD wale saare commits edit honge (base khud edit nahi hota).
BEFORE STATE:       feature branch par 4 messy commits.
PRACTICAL DEMO:     git rebase -i HEAD~4  → editor mein todo list edit
EXPECTED OUTPUT:    Editor khulta hai + baad mein "Successfully rebased".
AFTER STATE:        4 commits → 1 clean commit (squash example neeche).
INTERNAL WORKING:   Git ek "todo" list banata hai; aap actions chunte ho; Git list ke hisaab se commits replay karta hai.
VARIATIONS:         pick, reword, edit, squash, fixup, drop, exec
REAL-WORLD USE CASE:PR kholne se pehle apne WIP commits ko ek clean commit mein squash karna.
COMMON ERRORS:      Base galat chunna (HEAD~4 vs HEAD~3); squash/fixup ka top commit galat jagah.
BEST PRACTICES:     Backup branch; sabse purana commit top par rehta hai; shared history kabhi nahi.
```

### 4. Real-Life Analogy
Aapne essay ka **rough draft** likha — bees jagah kaat-peet, "yahan add karna", "typo". Interactive rebase = final submission se pehle sab draft notes ko ek **clean fair copy** mein badalna.

### The 6 Actions (todo keywords)
| Keyword | Short | Kya karta hai |
|---------|-------|---------------|
| `pick` | `p` | Commit ko jaise hai waise rakho |
| `reword` | `r` | Commit rakho, par **message badlo** |
| `edit` | `e` | Yahan ruk kar commit ke content ko badalne ka mauka |
| `squash` | `s` | Pichhle commit ke saath **mila do**, dono messages combine |
| `fixup` | `f` | squash jaisa, par **is commit ka message phenk do** |
| `drop` | `d` | Commit ko **hata do** (delete) |

> 📌 Editor mein commits **sabse purana upar, sabse naya neeche** dikhte hain (log ka ulta).

### 8. BEFORE — `student-portfolio` ki messy feature branch
```bash
git switch feature/contact-form
git log --oneline -4
```
```
9f3c1a2 fix typo in button      ← HEAD (newest)
4b7e8d0 add validation (wip)
2c9a5f1 oops forgot label
a1b2c3d add contact form html   ← (oldest of these 4)
```
Chaar commits, par logically yeh **ek** feature hai ("Contact form add kiya"). Isko squash karte hain.

### 9. Command
```bash
git branch backup-contact-form        # ⚠️ safety backup pehle!
git rebase -i HEAD~4
```

### 10. Editor khulta hai (todo list)
```
pick a1b2c3d add contact form html
pick 2c9a5f1 oops forgot label
pick 4b7e8d0 add validation (wip)
pick 9f3c1a2 fix typo in button

# Rebase a1b2c3d..9f3c1a2 onto <base> (4 commands)
# p, pick = use commit
# r, reword = use commit, but edit the commit message
# e, edit = use commit, but stop for amending
# s, squash = use commit, but meld into previous commit
# f, fixup = like "squash", but discard this commit's log message
# d, drop = remove commit
```

### Squash ke liye todo edit karo
Pehla commit `pick` rakho; baaki teen ko `squash` (ya `fixup`) karo taaki sab pehle mein mil jaayein:
```
pick   a1b2c3d add contact form html
squash 2c9a5f1 oops forgot label
squash 4b7e8d0 add validation (wip)
squash 9f3c1a2 fix typo in button
```
Save & close.

### Dusra editor — combined commit message
```
# This is a combination of 4 commits.
# This is the 1st commit message:

add contact form html

# This is the commit message #2:
oops forgot label
# ... (aur messages)
```
Isko saaf karke ek acchi message likho:
```
feat: add contact form with label and validation
```
Save & close.

### 11. AFTER — Output + nayi history
```
Successfully rebased and updated refs/heads/feature/contact-form.
```
```bash
git log --oneline -1
```
```
e5f6a7b feat: add contact form with label and validation   ← illustrative
```
**4 commits → 1 clean commit.** 🎉 Ab PR ready hai.

### Before → After graph (squash)
```
BEFORE:  ...C---a1b2c3d---2c9a5f1---4b7e8d0---9f3c1a2   feature
AFTER:   ...C---e5f6a7b   feature     (sab ek mein squash)
```

### 12. Internal Working
- Git todo list ko upar-se-neeche padhta hai.
- `pick` → commit replay. `squash`/`fixup` → pichhle replayed commit ke saath content mila kar ek naya commit.
- Final commit ka **naya SHA** (`e5f6a7b`) banta hai — purane 4 commits ab branch par reachable nahi (par reflog mein 90 din tak milenge, M15 dekho).

### 16. Common Mistakes
- Pehli line ko `squash` kar dena → error ("cannot squash without a previous commit"). Sabse upar wala hamesha `pick`/`reword`.
- Galat `HEAD~N` → zyada ya kam commits aa gaye.
- `reword` chahiye tha par `squash` kar diya.

### 17. Troubleshooting
- Beech mein conflict → solve, `git add`, `git rebase --continue`.
- Sab cancel → `git rebase --abort` (branch waise ki waise, backup bhi hai).
- Galti se commits "gayab" → `git reflog` se recover (M15).

---

## COMMAND 3 — `git rebase --continue`

```
COMMAND:            git rebase --continue
PURPOSE:            Conflict solve karne (ya edit stop ke baad) rebase ko aage badhana.
WHY:                Rebase beech mein conflict/edit par rukta hai; usse resume karne ke liye.
SYNTAX:             git rebase --continue
SYNTAX BREAKDOWN:   Koi argument nahi; staged resolution ko use karke agla commit replay karta hai.
BEFORE STATE:       Rebase conflict par ruka ("CONFLICT ... Merge conflict in <file>").
PRACTICAL DEMO:     file theek karo → git add <file> → git rebase --continue
EXPECTED OUTPUT:    Agla commit apply hota hai ya "Successfully rebased".
AFTER STATE:        Rebase aage badh gaya / poora ho gaya.
INTERNAL WORKING:   Git aapke staged (git add) version ko us commit ka result maan kar next patch apply karta hai.
VARIATIONS:         --continue vs --skip vs --abort
REAL-WORLD USE CASE:Multi-commit rebase mein har conflict ke baad continue karna.
COMMON ERRORS:      git add bhoolna; phir continue "No changes - did you forget to use git add?".
BEST PRACTICES:     Conflict markers (<<<<<<<) poore hatao; git status se confirm.
```

### Visual Flow — conflict ke time
```
git rebase main
     |
     v
 CONFLICT in contact.html  ← rebase ruk gaya
     |
     | 1) file edit karo (markers hatao)
     | 2) git add contact.html
     v
git rebase --continue  ──► agla commit ──► "Successfully rebased"
```

### Realistic conflict output
```bash
git rebase main
```
```
Auto-merging contact.html
CONFLICT (content): Merge conflict in contact.html
error: could not apply 4b7e8d0... add validation (wip)
hint: Resolve all conflicts manually, mark them resolved with
hint: "git add/rm <conflicted_files>", then run "git rebase --continue".
Could not apply 4b7e8d0... add validation (wip)
```
Fix karne ke baad:
```bash
git add contact.html
git rebase --continue
```
```
Successfully rebased and updated refs/heads/feature/contact-form.
```

### 16. Common Mistake
`git add` bhoolna, phir continue chalana:
```
No changes - did you forget to use 'git add'?
```

---

## COMMAND 4 — `git rebase --abort`

> 🛟 Yeh aapka **safety net** hai.

```
COMMAND:            git rebase --abort
PURPOSE:            Chal raha rebase poora cancel; branch ko rebase se pehle wali exact state par wapas.
WHY:                Jab conflicts bahut ho jaayein ya galti ho, to safely pehle wali state par lautna.
SYNTAX:             git rebase --abort
SYNTAX BREAKDOWN:   Koi argument nahi; Git ORIG_HEAD par wapas reset karta hai.
BEFORE STATE:       Rebase beech mein (conflict/paused).
PRACTICAL DEMO:     git rebase --abort
EXPECTED OUTPUT:    (koi output nahi, ya prompt wapas) — rebase cancel.
AFTER STATE:        Branch bilkul waisi jaisi rebase se pehle thi. Zero nuksaan.
INTERNAL WORKING:   Git rebase shuru karte waqt save ki gayi ORIG_HEAD par HEAD ko reset kar deta hai.
VARIATIONS:         merge, cherry-pick ke bhi --abort hote hain.
REAL-WORLD USE CASE:"Yeh rebase galat ja raha hai" — sab chhod kar safe wapas.
COMMON ERRORS:      "No rebase in progress?" → koi rebase chal hi nahi raha.
BEST PRACTICES:     Doubt ho to abort karo — kuch nahi bigadta.
```

### Demo
```bash
git rebase --abort
git status
```
```
On branch feature/contact-form
nothing to commit, working tree clean
```
Branch rebase-se-pehle wali state par — **100% safe**.

---

## COMMAND 5 — `git rebase --skip`

> ⚠️ **Dhyan se:** `--skip` current problematic commit ko **poora chhod** deta hai (uska change history se nikal jaata hai). Tabhi use karo jab wo commit sach mein chahiye hi nahi (e.g. empty/duplicate ho gaya).

```
COMMAND:            git rebase --skip
PURPOSE:            Current commit (jahan conflict hai) ko skip karke rebase aage badhana — us commit ka change chhod kar.
WHY:                Jab ek commit ab zaroori nahi (empty ho gaya / change already mil chuka).
SYNTAX:             git rebase --skip
SYNTAX BREAKDOWN:   Koi argument nahi; current patch drop, next patch par jump.
BEFORE STATE:       Rebase ek conflict par ruka hua.
PRACTICAL DEMO:     git rebase --skip
EXPECTED OUTPUT:    Agla commit apply / "Successfully rebased".
AFTER STATE:        Skipped commit ka change final history mein NAHI hai.
INTERNAL WORKING:   Git current commit ko apply kiye bina todo list mein aage badh jaata hai.
VARIATIONS:         --continue (change rakho) vs --skip (change chhod do) vs --abort (sab cancel).
REAL-WORLD USE CASE:Ek commit jiska change main par already aa chuka → rebase par wo empty conflict dikha raha → skip.
COMMON ERRORS:      Galti se zaroori commit skip kar dena → data "gayab" (reflog se recover).
BEST PRACTICES:     Skip se pehle `git show <commit>` dekh lo ki kya chhoot raha hai.
```

### --continue vs --skip vs --abort (decision table)
| Situation | Command |
|-----------|---------|
| Conflict theek kiya, change rakhna hai | `git rebase --continue` |
| Yeh commit ab chahiye hi nahi | `git rebase --skip` |
| Poora rebase cancel, safe wapas | `git rebase --abort` |

---

## 🎯 Puri Squash Workflow — ek nazar mein (student-portfolio)
```bash
git switch feature/contact-form
git branch backup-contact-form          # 1. safety
git log --oneline -4                     # 2. dekho 4 messy commits
git rebase -i HEAD~4                      # 3. todo: pick + 3x squash
# ... editor mein message saaf karo ...
git log --oneline -1                      # 4. ab 1 clean commit
git switch main
git merge feature/contact-form            # 5. fast-forward, clean merge
```

---

# 📝 PRACTICE PACK — Module 14

### A) 5 MCQ
1. Rebase aur merge mein core farak kya hai?
   a) Rebase delete karta hai  b) Rebase linear history banata, merge commit nahi  c) Merge tezz hai  d) Koi farak nahi

2. Golden Rule of Rebase kya kehta hai?
   a) Hamesha rebase karo  b) Shared/public history kabhi rebase mat karo  c) Rebase sirf Windows par  d) Rebase ke baad delete karo

3. Interactive rebase mein commit ko rakhna par uska content bhi edit karne ka keyword?
   a) pick  b) drop  c) edit  d) reword

4. 4 commits ko 1 mein milane ke liye (pehla pick, baaki)?
   a) drop  b) squash/fixup  c) reword  d) exec

5. Rebase beech mein sab galat lage — safe wapas jaane ki command?
   a) git rebase --continue  b) git rebase --skip  c) git rebase --abort  d) git reset --hard

### B) 3 Command Exercises
1. Apni local `feature/x` branch ko updated `main` par rebase karo (backup branch banane ke baad).
2. Aakhri 3 commits ko interactive rebase se 1 commit mein squash karo, message `feat: ...` do.
3. Ek commit ka sirf **message** interactive rebase se badlo (content nahi).

### C) 2 Debugging Questions
1. `git rebase -i HEAD~3` mein pehli line `squash` kar di — error aaya. Kyun aur fix?
2. Rebase conflict theek kiya par `git rebase --continue` par aaya: `No changes - did you forget to use 'git add'?` — kya bhool hui?

### D) 1 Real-World Scenario
Aapne `feature/payment` par 7 WIP commits kiye hain aur PR kholna hai. Team lead ne kaha "clean, reviewable history chahiye". Aap kya karoge step-by-step? (Hint: backup → interactive rebase → squash → updated main par rebase → push.)

### E) 1 Practical Assignment
`student-portfolio` mein `feature/contact-form` par 4 dummy commits banao (html, label, validation, typo-fix). Interactive rebase se inhe ek `feat: add contact form` commit mein squash karo. Pehle aur baad ka `git log --oneline` copy karke likho ki SHA kaise badla.

---

## ✅ ANSWER KEY — Module 14

**MCQ:** 1-b, 2-b, 3-c (`edit` content ke liye rukta; `reword` sirf message), 4-b, 5-c

**Command Exercises:**
1. `git branch backup-x` → `git switch feature/x` → `git rebase main`
2. `git rebase -i HEAD~3` → pehla `pick`, baaki do `squash` → combined message `feat: ...`
3. `git rebase -i HEAD~N` → us commit ki line par `reword` → save → naya message type karo

**Debugging:**
1. Sabse upar (sabse purana) commit ke paas koi "pichhla" commit nahi hota jisme squash ho — isliye top line hamesha `pick`/`reword`. Fix: pehli line `pick`, baaki `squash`.
2. Conflict file edit ke baad `git add <file>` nahi kiya. Pehle `git add`, phir `git rebase --continue`.

**Scenario:** `git branch backup-payment` → `git rebase -i HEAD~7` → pehla `pick`, baaki 6 `squash`/`fixup` → clean message → `git fetch && git rebase origin/main` → `git push --force-with-lease` (sirf apni branch, kyunki history rewrite hui).

**Assignment:** Check — pehle 4 alag SHAs, rebase ke baad 1 naya SHA; student ko dikhna chahiye ki original 4 SHAs reflog mein ab bhi hain.
