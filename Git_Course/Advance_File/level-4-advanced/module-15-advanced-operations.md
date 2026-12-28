# MODULE 15 — Advanced Operations (Level 4: Advanced Git)

> **Project continuity:** Is module mein `student-portfolio` repo par hum: (1) release `v1.0.0` **tag** karenge, (2) ek bug dhoondhne ke liye `git blame` aur `git bisect` (binary search) use karenge, (3) ek commit ko doosri branch par `cherry-pick` karenge, aur (4) `reflog` se "kho gaye" commit recover karenge. Repo ki history already rich hai (M1–M14 ke commits).

---

## Module ka Map

| # | Command | Kaam |
|---|---------|------|
| 1 | `git cherry-pick <sha>` | Ek specific commit ko doosri branch par copy |
| 2 | `git reflog` | HEAD ki movement ka poora history (recovery ka super-tool) |
| 3 | `git bisect` | Binary search se bug laane wala commit dhoondho |
| 4 | `git blame <file>` | Har line kisne/kab/kaunse commit mein likhi |
| 5 | `git tag` | Release markers (lightweight vs annotated) + push |
| 6 | `git worktree` | Ek repo ki multiple working directories ek saath |
| — | Advanced `git diff` & `git log` | Pro-level inspection |

---

## COMMAND 1 — `git cherry-pick`

```
COMMAND:            git cherry-pick a1b2c3d
PURPOSE:            Kisi aur branch ke ek (ya kuch) specific commit ko current branch par dobara apply karna.
WHY:                Poori branch merge kiye bina sirf ek zaroori commit (e.g. hotfix) ko kahin aur le jaana.
SYNTAX:             git cherry-pick <commit-sha> [<sha2> ...]
SYNTAX BREAKDOWN:   cherry-pick = command; <commit-sha> = jo commit copy karna hai.
BEFORE STATE:       main par ek bug-fix commit hai jo release branch par bhi chahiye.
PRACTICAL DEMO:     git switch release/1.0  →  git cherry-pick a1b2c3d
EXPECTED OUTPUT:    (neeche) — naya commit current branch par.
AFTER STATE:        Wahi change ab current branch par ek NAYE commit (naya SHA) ke roop mein.
INTERNAL WORKING:   Git us commit ka diff nikal kar current HEAD ke upar apply karta hai, naya commit banata hai.
VARIATIONS:         -n (no commit), -x (cherry-pick note), A..B (range), --continue/--abort
REAL-WORLD USE CASE:main par mila urgent bug-fix ko release branch par bina poora merge kiye le jaana.
COMMON ERRORS:      Conflict; duplicate change; galat SHA.
BEST PRACTICES:     -x use karo (source commit note); minimum commits pick karo.
```

### 4. Real-Life Analogy
Dusre ke dabbe se sirf **ek chocolate** uthaana — poora dabba nahi. cherry-pick = sirf wo ek commit utha lo.

### 8–11. Demo (student-portfolio)
`main` par bug-fix commit `a1b2c3d` ("fix: email validation regex") hai, jo `release/1.0` par bhi chahiye:
```bash
git switch release/1.0
git cherry-pick a1b2c3d
```
```
[release/1.0 9c8d7e6] fix: email validation regex
 Date: Mon Dec 29 11:20:00 2026 +0530
 1 file changed, 2 insertions(+), 1 deletion(-)
```
> `9c8d7e6 — illustrative` — **naya SHA** (content same, par naya commit).

### 14. Variations
| Command | Kaam |
|---------|------|
| `git cherry-pick A B C` | Multiple commits |
| `git cherry-pick A..B` | Range (A ko chhod kar B tak) |
| `git cherry-pick -n <sha>` | Apply karo par commit mat karo (staged chhodo) |
| `git cherry-pick -x <sha>` | Message mein "(cherry picked from ...)" note |
| `git cherry-pick --abort` | Conflict ke baad cancel |

### 17. Troubleshooting
- Conflict → fix → `git add` → `git cherry-pick --continue`.
- Cancel → `git cherry-pick --abort`.

---

## COMMAND 2 — `git reflog` 🛟

```
COMMAND:            git reflog
PURPOSE:            HEAD (aur branches) jahan-jahan gaye uska local log — har move (commit, checkout, reset, rebase) record.
WHY:                "Kho gaye" commits recover karne ka sabse bada hathiyaar (reset --hard, rebase ke baad bhi).
SYNTAX:             git reflog [show <ref>]
SYNTAX BREAKDOWN:   reflog = reference log; har entry: <sha> HEAD@{n}: <action>.
BEFORE STATE:       Galti se git reset --hard ya rebase ne commits "gayab" kar diye.
PRACTICAL DEMO:     git reflog  →  git reset --hard HEAD@{2}
EXPECTED OUTPUT:    (neeche) HEAD@{n} entries ki list.
AFTER STATE:        Purana commit wapas reachable (recovered).
INTERNAL WORKING:   Git har HEAD update ko .git/logs/HEAD mein likhta hai (~90 din default).
VARIATIONS:         git reflog show <branch>, git reflog expire
REAL-WORLD USE CASE:"Maine reset --hard kar diya, mere 2 commits chale gaye!" → reflog se seconds mein wapas.
COMMON ERRORS:      Reflog local hai — clone/doosri machine par nahi; expire ke baad gayab.
BEST PRACTICES:     Koi bhi "data gaya" situation mein SABSE PEHLE reflog dekho.
```

### 8–11. Recovery Demo
Maan lo galti se:
```bash
git reset --hard HEAD~2     # ⚠️ 2 commits "gayab"
git reflog
```
```
7a8b9c0 HEAD@{0}: reset: moving to HEAD~2
e5f6a7b HEAD@{1}: commit: feat: add contact form with label and validation
4b7e8d0 HEAD@{2}: commit: add validation (wip)
2c9a5f1 HEAD@{3}: commit: oops forgot label
```
`e5f6a7b` abhi bhi reflog mein hai → recover:
```bash
git reset --hard HEAD@{1}
```
```
HEAD is now at e5f6a7b feat: add contact form with label and validation
```
✅ Commit wapas. **Reflog = Git ka undo-history.**

### 13. Visual Flow
```
Har HEAD move → .git/logs/HEAD mein likhi jaati hai
reset --hard ne pointer hilaya, par commit object abhi bhi maujood
reflog usi object ka SHA dikhata → reset/branch se wapas reachable
```

---

## COMMAND 3 — `git bisect` 🔍 (Binary Search for Bugs)

```
COMMAND:            git bisect start / good / bad
PURPOSE:            Binary search se wo exact commit dhoondhna jisne bug introduce kiya.
WHY:                Sainkdon commits mein se bug laane wala commit haath se dhoondhna slow; bisect log(n) steps mein.
SYNTAX:             git bisect start → git bisect bad [<sha>] → git bisect good <sha> → (test, repeat) → git bisect reset
SYNTAX BREAKDOWN:   start = shuru; bad = yahan bug hai; good = yahan sahi tha; Git beech ka commit checkout karega test ke liye.
BEFORE STATE:       Pata hai aaj (HEAD) bug hai, 2 hafte pehle (v1.0.0) sahi tha. Beech kahan toota — pata nahi.
PRACTICAL DEMO:     (neeche) interactive good/bad loop.
EXPECTED OUTPUT:    "<sha> is the first bad commit" + commit details.
AFTER STATE:        Bug laane wala exact commit pata; bisect reset se normal state.
INTERNAL WORKING:   Git good..bad range ko aadha-aadha kar ke beech ka commit checkout karta; aap test karke good/bad batate; range aadhi hoti jaati.
VARIATIONS:         git bisect run <script> (automated), git bisect skip, git bisect reset
REAL-WORLD USE CASE:"Form 2 hafte pehle chal raha tha, ab tootaa — kaunse commit ne toda?" 500 commits → ~9 tests.
COMMON ERRORS:      bisect reset bhoolna (detached HEAD par atak jaana); good/bad ulta batana.
BEST PRACTICES:     Har step par ek hi cheez test karo; end par hamesha git bisect reset.
```

### 4. Real-Life Analogy
Dictionary mein word dhoondhna — poore page ek-ek karke nahi, **beech kholo**, idhar hai ya udhar decide karo, aadha chhod do. Har step problem aadhi. 500 commits → sirf ~9 tests (log₂500 ≈ 9).

### 8–11. Demo (student-portfolio — contact form bug)
Bug: aaj contact form submit par crash. `v1.0.0` (2 hafte pehle) par sahi tha.
```bash
git bisect start
git bisect bad                 # current HEAD mein bug hai
git bisect good v1.0.0         # is tag par sab sahi tha
```
```
Bisecting: 12 revisions left to test after this (roughly 4 steps)
[d4e5f6a] refactor: split form js into modules
```
Git ne beech ka commit checkout kar diya. Ab test karo:
```bash
# form test karo browser mein / script chalao
git bisect good      # agar yahan sahi hai
# ya
git bisect bad       # agar yahan bhi bug hai
```
Yeh loop chalta rahega (Git har baar aadha range chhodega) jab tak:
```
d4e5f6a is the first bad commit
commit d4e5f6a
Author: ...
    refactor: split form js into modules
 2 files changed, 40 insertions(+), 12 deletions(-)
```
🎯 **Mil gaya** — is commit ne bug daala. Ab normal state par wapas:
```bash
git bisect reset
```
```
Previous HEAD position was d4e5f6a refactor: split form js into modules
Switched to branch 'main'
```

### 14. Variation — Automated bisect
Agar ek test script ho (exit 0 = good, non-zero = bad):
```bash
git bisect start HEAD v1.0.0
git bisect run ./test-form.sh      # Git khud sab test chalayega
```

### 16. Common Mistakes
- `git bisect reset` bhoolna → detached HEAD par atak jaana.
- good/bad ulta batana → galat commit milega.

---

## COMMAND 4 — `git blame`

```
COMMAND:            git blame contact.html
PURPOSE:            File ki har line ke saamne batana — yeh line kaunse commit mein, kisne, kab add/badli.
WHY:                "Yeh ajeeb line kisne aur kyun daali?" — history investigate karne ke liye.
SYNTAX:             git blame <file>        # options: -L start,end  -e  -w
SYNTAX BREAKDOWN:   blame = command; <file> = jis file ko inspect karna; har line: <sha> (author date line#) code.
BEFORE STATE:       contact.html mein ek buggy validation line, pata nahi kahan se aayi.
PRACTICAL DEMO:     git blame -L 10,14 contact.html
EXPECTED OUTPUT:    (neeche) per-line sha/author/date.
AFTER STATE:        Pata chal gaya kaunse commit ne wo line daali → us commit ko dekho.
INTERNAL WORKING:   Git har line ko history mein peeche trace karta hai ki wo kis commit mein last change hui.
VARIATIONS:         -L (line range), -w (whitespace ignore), -e (email), -C/-M (moved/copied code)
REAL-WORLD USE CASE:Bug wali line ka origin commit nikaal kar "kyun likhi thi" samajhna before fixing.
COMMON ERRORS:      blame ko "doshi dhoondhna" samajhna — asal mein context ke liye hai.
BEST PRACTICES:     -L se sirf relevant lines; -w se formatting-only changes ignore.
```

### 8–11. Demo (student-portfolio)
```bash
git blame -L 10,14 contact.html
```
```
d4e5f6a (Asha  2026-12-15 14:02 10) function validate(email) {
d4e5f6a (Asha  2026-12-15 14:02 11)   return email.split('@')[1];   // buggy
a1b2c3d (Ravi  2026-11-30 09:10 12) }
7b3c2a1 (Ravi  2026-11-28 18:40 13) form.addEventListener('submit', validate);
7b3c2a1 (Ravi  2026-11-28 18:40 14) // end
```
> SHAs illustrative. Line 11 (buggy) `d4e5f6a` se aayi — wahi commit jo bisect ne pakda! Ab `git show d4e5f6a` se poora context.

### 13. blame + bisect + show — investigation combo
```
git bisect  →  kaunsa commit tootaa (d4e5f6a)
git blame   →  file mein kaunsi line us commit se aayi
git show d4e5f6a  →  us commit ka poora diff + message
```

---

## COMMAND 5 — `git tag` 🏷️

```
COMMAND:            git tag -a v1.0.0 -m "First stable release"
PURPOSE:            Kisi commit par ek permanent naam-wala marker lagana (jaise release version).
WHY:                Releases (v1.0.0, v2.1.3) ko aasaani se dhoondhne/checkout karne ke liye — SHA yaad rakhne ki zaroorat nahi.
SYNTAX:             git tag <name>                      # lightweight
                    git tag -a <name> -m "<msg>"        # annotated
SYNTAX BREAKDOWN:   -a = annotated (full object: tagger, date, message); -m = message.
BEFORE STATE:       main par stable commit jise "release 1.0.0" mark karna hai.
PRACTICAL DEMO:     git tag -a v1.0.0 -m "First stable release"  →  git push origin v1.0.0
EXPECTED OUTPUT:    (annotated — koi output nahi; push par upload dikhta).
AFTER STATE:        Commit par v1.0.0 tag; push ke baad GitHub par bhi.
INTERNAL WORKING:   Annotated = alag tag object (.git/refs/tags/). Lightweight = sirf commit par pointer.
VARIATIONS:         lightweight vs annotated; -d delete; push --tags; checkout tag
REAL-WORLD USE CASE:Har production release par annotated tag; GitHub Releases/CI isi par chalte.
COMMON ERRORS:      Tag push karna bhoolna (tags default push nahi hote); lightweight par release use karna.
BEST PRACTICES:     Releases ke liye hamesha ANNOTATED; semantic versioning (vMAJOR.MINOR.PATCH).
```

### Lightweight vs Annotated — zaroori farak
| | Lightweight | Annotated |
|--|-------------|-----------|
| Banta | `git tag v1.0.0` | `git tag -a v1.0.0 -m "..."` |
| Kya hai | Sirf commit par pointer (sticky note) | Poora Git object |
| Store karta | Tagger, date, message, (sign) | ❌ Kuch nahi, bas naam |
| Kab | Temp/local bookmark | **Releases (recommended)** |

### 8–11. Demo — v1.0.0 release (student-portfolio)
```bash
git switch main
git tag -a v1.0.0 -m "First stable release: home, about, contact pages"
git tag                      # list tags
```
```
v1.0.0
```
```bash
git show v1.0.0              # annotated tag details
```
```
tag v1.0.0
Tagger: Ravi <ravi@example.com>
Date:   Mon Dec 29 11:40:00 2026 +0530

First stable release: home, about, contact pages

commit e5f6a7b (tag: v1.0.0, HEAD -> main)
...
```

### Tags ko push karo (default push NAHI hote!)
```bash
git push origin v1.0.0        # ek specific tag
git push origin --tags        # saare tags
```
```
 * [new tag]         v1.0.0 -> v1.0.0
```

### 14. Variations
| Command | Kaam |
|---------|------|
| `git tag` | Saare tags list |
| `git tag -a v1.1.0 <sha>` | Purane commit par tag |
| `git tag -d v1.0.0` | Local tag delete |
| `git push origin --delete v1.0.0` | Remote tag delete |
| `git checkout v1.0.0` | Tag par (detached HEAD — M16) |

---

## COMMAND 6 — `git worktree`

```
COMMAND:            git worktree add ../portfolio-hotfix hotfix/login
PURPOSE:            Ek hi repo ke multiple branches ko alag-alag folders mein ek saath checkout karna.
WHY:                Branch switch kiye bina (stash ki jhanjhat ke bina) doosri branch par parallel kaam.
SYNTAX:             git worktree add <path> <branch>
SYNTAX BREAKDOWN:   add = naya worktree; <path> = naya folder; <branch> = wahan checkout branch.
BEFORE STATE:       main par aadha kaam; urgent hotfix doosri branch par chahiye bina current kaam chhede.
PRACTICAL DEMO:     git worktree add ../portfolio-hotfix -b hotfix/login
EXPECTED OUTPUT:    (neeche) naya folder prepare hota.
AFTER STATE:        Doosra folder, doosri branch — dono alag kaam ek saath, same .git share.
INTERNAL WORKING:   Ek hi .git repository, par har worktree ki apni working dir + HEAD.
VARIATIONS:         worktree list, worktree remove, add -b (nayi branch)
REAL-WORLD USE CASE:Feature pe kaam karte hue urgent hotfix — stash/switch ke bina alag folder mein.
COMMON ERRORS:      Ek branch do worktree mein checkout nahi ho sakti; folder manually delete karna (use remove).
BEST PRACTICES:     worktree remove se cleanup; worktree list se track.
```

### 8–11. Demo
```bash
git worktree add ../portfolio-hotfix -b hotfix/login
```
```
Preparing worktree (new branch 'hotfix/login')
HEAD is now at e5f6a7b feat: add contact form with label and validation
```
Ab `../portfolio-hotfix` folder mein jaa kar hotfix karo — original folder ka kaam chhede bina.
```bash
git worktree list
```
```
/Users/you/student-portfolio          e5f6a7b [main]
/Users/you/portfolio-hotfix           e5f6a7b [hotfix/login]
```
Cleanup:
```bash
git worktree remove ../portfolio-hotfix
```

---

## ⚡ Advanced `git diff` & `git log` Usages

### Advanced `git diff`
| Command | Kaam |
|---------|------|
| `git diff` | Working dir vs staging (unstaged changes) |
| `git diff --staged` | Staging vs last commit |
| `git diff main feature` | Do branch compare |
| `git diff v1.0.0 HEAD` | Release se ab tak kya badla |
| `git diff --stat` | Sirf file-wise summary (kitni lines) |
| `git diff a1b2c3d b4c5d6e -- contact.html` | Do commit, ek file |
| `git diff --word-diff` | Line ke andar word-level changes |

```bash
git diff --stat v1.0.0 HEAD
```
```
 contact.html | 14 ++++++++++----
 style.css    |  6 +++---
 2 files changed, 13 insertions(+), 7 deletions(-)
```

### Advanced `git log`
| Command | Kaam |
|---------|------|
| `git log --oneline --graph --all` | Saari branches ka visual tree |
| `git log --author="Ravi"` | Kisi author ke commits |
| `git log --since="2 weeks ago"` | Time filter |
| `git log --grep="fix"` | Message mein keyword |
| `git log -S "validate"` | "pickaxe" — jis commit ne yeh code add/remove kiya |
| `git log -p contact.html` | File ki poori change history (diffs ke saath) |
| `git log --oneline -5` | Aakhri 5 compact |

```bash
git log --oneline --graph --all -6
```
```
* e5f6a7b (HEAD -> main, tag: v1.0.0) feat: add contact form...
* 7b3c2a1 style: responsive nav
| * 9c8d7e6 (release/1.0) fix: email validation regex
|/
* a1b2c3d fix: email validation regex
* c3d4e5f docs: update README
```
> `-S "validate"` (pickaxe) bug-hunting ke liye zabardast — seedha wo commit jisne `validate` text ko chheda.

---

# 📝 PRACTICE PACK — Module 15

### A) 5 MCQ
1. Sirf ek specific commit ko doosri branch par le jaane ki command?
   a) merge  b) rebase  c) cherry-pick  d) tag

2. `git reset --hard` se "gaye" commit recover karne ka pehla kadam?
   a) git revert  b) git reflog  c) git clone dobara  d) kuch nahi ho sakta

3. 500 commits mein bug laane wala commit dhoondhne ka fastest tareeka?
   a) ek-ek checkout  b) git bisect (binary search)  c) git blame poori file  d) git log padho

4. Release ke liye kaunsa tag recommended hai?
   a) lightweight  b) annotated  c) dono barabar  d) koi nahi

5. `git push origin v1.0.0` ke bina tag banane par kya hota?
   a) GitHub par apne aap chala jaata  b) tag sirf local rehta, remote par nahi  c) error  d) commit delete

### B) 3 Command Exercises
1. `main` ke ek bug-fix commit ko `release/1.0` branch par cherry-pick karo.
2. `v2.0.0` annotated tag banao aur GitHub par push karo.
3. `git bisect` se ek bug laane wala commit dhoondho (`good = v1.0.0`, `bad = HEAD`), phir reset karo.

### C) 2 Debugging Questions
1. Tag banaya `git tag -a v1.0.0 -m "..."`, par GitHub Releases mein nahi dikh raha. Kyun? Fix?
2. `git bisect` ke baad `git status` par "HEAD detached" dikh raha hai aur branch nahi dikh rahi. Kya bhool hui?

### D) 1 Real-World Scenario
Production (`v1.0.0`) par contact form 2 hafte pehle sahi tha, aaj tootaa hai, beech mein ~40 commits hain. Aap exact dosh wala commit kaise dhoondhoge aur phir buggy line ka origin kaise confirm karoge? (Hint: bisect → blame → show.)

### E) 1 Practical Assignment
`student-portfolio` mein: (a) current stable commit par `v1.0.0` annotated tag lagao aur push karo; (b) ek file mein jaan-boojh kar bug daal kar 3 commit aage badho, phir `git bisect` se wo bug-commit dhoondho; (c) `git blame` se us buggy line ka commit confirm karo; (d) `git reflog` dekh kar bisect ke beech ke HEAD moves identify karo. Har step ka output note karo.

---

## ✅ ANSWER KEY — Module 15

**MCQ:** 1-c, 2-b, 3-b, 4-b, 5-b

**Command Exercises:**
1. `git switch release/1.0` → `git cherry-pick <bugfix-sha>` (conflict ho to fix + `--continue`)
2. `git tag -a v2.0.0 -m "Release 2.0.0"` → `git push origin v2.0.0`
3. `git bisect start` → `git bisect bad` → `git bisect good v1.0.0` → test loop (`good`/`bad`) → first bad commit mila → `git bisect reset`

**Debugging:**
1. Tags default push nahi hote. Fix: `git push origin v1.0.0` (ya `--tags`). GitHub Release tag push hone par banta hai.
2. `git bisect reset` chalana bhool gaye — wo HEAD ko branch par wapas laata. Fix: `git bisect reset`.

**Scenario:** `git bisect start` → `git bisect bad` (HEAD) → `git bisect good v1.0.0` → har step form test karke good/bad → "first bad commit" = dosh. Phir `git blame -L <lines> contact.html` se dekho buggy line usi commit se aayi; `git show <sha>` se poora diff confirm. End par `git bisect reset`.

**Assignment:** Check — (a) `git show v1.0.0` annotated details + remote par `[new tag]`; (b) bisect ne 3 commits mein se sahi bug-commit pakda; (c) blame ka SHA = bisect ka SHA; (d) reflog mein bisect ke `checkout: moving to ...` entries dikhein.
