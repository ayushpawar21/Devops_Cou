# MODULE 16 — Git Internals (Level 4: Advanced Git)

> **Project continuity:** Is module mein hum `student-portfolio` repo ke andar jhaank kar dekhenge ki Git **asal mein** hamare commits ko kaise store karta hai — `.git/` folder, objects (blob/tree/commit), references, HEAD, index, aur SHA hashes. Yeh conceptual + exploratory module hai: hum **padhne wale (read-only, safe)** commands use karenge jaise `git cat-file`, `git hash-object`, `git ls-tree`.

> ✅ **Safe module:** Yahan koi history-rewriting nahi. Sab commands sirf **dekhne** ke liye hain. (`.git/` ke andar files ko haath se edit mat karna — sirf explore.)

---

## Bada Picture: Git ek Content-Addressable Filesystem hai

Git andar se ek **chhota key-value database** hai: aap content dete ho, Git uska **SHA hash** banata hai (= key), aur content ko `.git/objects/` mein store karta hai. Wahi hash doobara content wapas laata hai. Isi liye isse **content-addressable** kehte hain — address content se hi banta hai.

### Char Tarah ke Objects
| Object | Kya store karta | Analogy |
|--------|-----------------|---------|
| **blob** | File ka **content** (naam nahi) | Ek document ka text |
| **tree** | Ek folder — naam + blob/tree ke pointers + modes | Folder ki listing |
| **commit** | Ek snapshot — top tree + parent(s) + author + message | Photo + uska caption/date |
| **tag** (annotated) | Ek commit par naam + tagger + message | Labelled bookmark |

### Object Model — Diagram
```
                 commit  e5f6a7b
                 ├─ tree    9a0b1c2   ──────────► ROOT TREE
                 ├─ parent  a1b2c3d
                 ├─ author  Ravi <...>
                 └─ message "feat: add contact form"
                                │
                                ▼
            tree 9a0b1c2 (root folder)
            ├─ 100644 blob 3b18e..  index.html
            ├─ 100644 blob 7c4a2..  contact.html
            └─ 040000 tree 5d9f1..  css/
                                         │
                                         ▼
                        tree 5d9f1.. (css folder)
                        └─ 100644 blob 8e2b0..  style.css
```
- **commit** → ek **tree** (poora project snapshot) ko point karta.
- **tree** → **blobs** (files) aur doosre **trees** (subfolders) ko point karta.
- **blob** → sirf content. (File ka naam blob mein nahi — **tree** mein hota hai.)

### Snapshots, diffs nahi
Zyada tools "changes/diffs" store karte hain. Git har commit par poora **snapshot** store karta hai — par jo file nahi badli, uska **wahi purana blob reuse** hota (same content = same hash = ek hi object). Isliye efficient bhi aur simple bhi.

---

## References, HEAD, aur Index

### References (refs)
Ek branch (`main`) asal mein ek **chhoti file** hai jisme ek commit ka SHA likha hai. Isi ko **reference** kehte hain.
- `.git/refs/heads/main` → `e5f6a7b...` (branch ki tip)
- `.git/refs/tags/v1.0.0` → tag object / commit ka SHA
- Naya commit → branch file bas naye SHA par update ho jaati. Branch "sasti" isiliye hai.

### HEAD
`HEAD` = "main abhi kahan hoon". Normally yeh **ek branch ki taraf ishaara** karta (symbolic ref):
```
.git/HEAD  →  "ref: refs/heads/main"
```
Jab aap `git switch feature` karte ho, HEAD `refs/heads/feature` par point karne lagta hai.

### Index (Staging Area)
**Index** = `.git/index` ek binary file jo **next commit ki taiyari** rakhti hai. Jab aap `git add` karte ho, file ka blob ban kar index mein register ho jaata hai. `git commit` index se hi tree banata hai.
```
Working Directory  ──git add──►  Index (.git/index)  ──git commit──►  Repository (objects)
   (aapki files)                   (next snapshot)                       (permanent history)
```

---

## SHA-1 / SHA-256 Hashes

Har object ka naam ek **hash** hota hai — content ka cryptographic fingerprint.
- Default/classic: **SHA-1** → 40 hex characters (e.g. `e5f6a7b8c9d0...`).
- Naya option: **SHA-256** → 64 hex characters (modern repos, `git init --object-format=sha256`).
- Same content → **hamesha same hash**. Thoda bhi badla → bilkul alag hash.
- Isi se Git **integrity** check karta: agar object corrupt ho, hash match nahi karega.

> Hum aksar sirf pehle **7 characters** likhte hain (short SHA, e.g. `e5f6a7b`) — Git itne se hi object pehchaan leta jab tak unique ho.

---

## COMMAND 1 — `git hash-object`

```
COMMAND:            git hash-object <file>
PURPOSE:            Kisi content ka SHA hash compute karna (aur chaaho to object store karna) — bina commit kiye.
WHY:                Yeh dekhne ke liye ki Git content se hash kaise banata — internals samajhne ka pehla kadam.
SYNTAX:             git hash-object [-w] [--stdin] <file>
SYNTAX BREAKDOWN:   -w = object ko .git/objects mein likho (warna sirf hash print); --stdin = input stdin se.
BEFORE STATE:       Ek file hai; uska Git blob hash janna hai.
PRACTICAL DEMO:     echo "hello git" | git hash-object --stdin
EXPECTED OUTPUT:    40-char SHA (neeche).
AFTER STATE:        (-w ke bina) kuch store nahi; sirf hash pata chala.
INTERNAL WORKING:   Git header "blob <size>\0" + content jodta, phir SHA-1 leta — wahi blob ka naam.
VARIATIONS:         -w (store), --stdin, -t <type>
REAL-WORLD USE CASE:Internals seekhna; verify karna ki do files ka content same hai (same hash).
COMMON ERRORS:      -w bhoolna fir "object nahi mil raha" (store hua hi nahi).
BEST PRACTICES:     Experiment ke liye test repo use karo.
```

### 8–11. Demo (student-portfolio)
```bash
echo "hello git" | git hash-object --stdin
```
```
8d0e41234f24c9d3c3c3f0e6c3e3f3e3b3a3c3d3
```
> SHA illustrative. Yeh "hello git" content ka blob hash hai. **Content badlo → hash poora badal jaayega.**

Store karke dekho:
```bash
echo "hello git" | git hash-object -w --stdin
```
Ab yeh blob `.git/objects/8d/0e4123...` mein maujood hai.

### 12. Internal Working
Git hash sirf raw content par nahi — pehle ek **header** jodta: `blob <byte-size>\0`, phir content. Us pure cheez ka SHA-1 lेता. Isliye khali file ka bhi fixed hash hota.

---

## COMMAND 2 — `git cat-file -p` (Objects ke andar jhaanko)

```
COMMAND:            git cat-file -p <object-sha>
PURPOSE:            Kisi Git object (blob/tree/commit/tag) ka content "pretty" form mein dikhana.
WHY:                Yeh dekhne ke liye ki ek commit/tree/blob ke andar ASAL mein kya likha hai.
SYNTAX:             git cat-file -p <sha>        # -t = type, -s = size
SYNTAX BREAKDOWN:   -p = pretty-print content; -t = object ka type; -s = size bytes.
BEFORE STATE:       Ek object SHA pata hai (commit/tree/blob).
PRACTICAL DEMO:     git cat-file -p HEAD   (commit)  →  phir uska tree  →  phir blob
EXPECTED OUTPUT:    (neeche) object ke andar ka data.
AFTER STATE:        Object ka andar samajh aaya — pointers chain se poora snapshot.
INTERNAL WORKING:   Git compressed object ko .git/objects se padh kar decode karta.
VARIATIONS:         -t (type), -s (size), -p (content)
REAL-WORLD USE CASE:Internals debugging; "yeh tree kaun si files point karti" samajhna.
COMMON ERRORS:      Galat/short SHA jo unique nahi; blob ko tree samajhna.
BEST PRACTICES:     commit → tree → blob ke chain ko step-by-step follow karo.
```

### 8–11. Object chain explore karo (student-portfolio)

**Step 1 — commit object dekho:**
```bash
git cat-file -p HEAD
```
```
tree 9a0b1c2d3e4f5a6b7c8d9e0f1a2b3c4d5e6f7a8b
parent a1b2c3d4e5f6a7b8c9d0e1f2a3b4c5d6e7f8a9b0
author Ravi <ravi@example.com> 1767071400 +0530
committer Ravi <ravi@example.com> 1767071400 +0530

feat: add contact form with label and validation
```
> Dekho: commit ke andar ek **tree** SHA (snapshot), ek **parent** (pichhla commit), author, message.

**Step 2 — wo root tree dekho:**
```bash
git cat-file -p 9a0b1c2
```
```
100644 blob 3b18e512dba79e4c8300dd08aeb37f8e728b8dad    index.html
100644 blob 7c4a2b19f0e5d6c3a8b9d0e1f2a3b4c5d6e7f8a9    contact.html
040000 tree 5d9f1a2b3c4d5e6f7a8b9c0d1e2f3a4b5c6d7e8f    css
```
> `100644` = normal file, `040000` = folder (sub-tree). Har file ka blob SHA + naam yahan tree mein hai.

**Step 3 — ek blob (file content) dekho:**
```bash
git cat-file -p 3b18e512
```
```
<!DOCTYPE html>
<html>
<head><title>My Portfolio</title></head>
<body> ... </body>
</html>
```
> 🎉 Yeh `index.html` ka asli content hai — blob mein naam nahi, sirf content.

**Type aur size:**
```bash
git cat-file -t HEAD      # commit
git cat-file -t 9a0b1c2   # tree
git cat-file -t 3b18e512  # blob
git cat-file -s 3b18e512  # size in bytes
```
```
commit
tree
blob
284
```

### 13. Visual — chain follow karna
```
HEAD ──► commit e5f6a7b
             │ tree
             ▼
          tree 9a0b1c2 ──► blob 3b18e.. (index.html)
                        ──► blob 7c4a2.. (contact.html)
                        ──► tree 5d9f1.. (css/) ──► blob 8e2b0.. (style.css)
```

---

## COMMAND 3 — `git ls-tree`

```
COMMAND:            git ls-tree <tree-ish>
PURPOSE:            Ek tree (folder snapshot) ki listing dikhana — mode, type, sha, naam.
WHY:                Kisi commit/tree ke andar kaunsi files/folders hain, ek clean listing mein dekhne ke liye.
SYNTAX:             git ls-tree [-r] [-l] <tree-ish>   # e.g. HEAD, <tree-sha>, HEAD:css
SYNTAX BREAKDOWN:   -r = recursive (sub-folders bhi); -l = size dikhao; <tree-ish> = commit ya tree reference.
BEFORE STATE:       Ek commit/tree ka content listing chahiye.
PRACTICAL DEMO:     git ls-tree HEAD   →   git ls-tree -r HEAD
EXPECTED OUTPUT:    (neeche) per-entry mode/type/sha/name.
AFTER STATE:        Snapshot ka structure saaf dikh gaya.
INTERNAL WORKING:   cat-file -p tree jaisa, par structured; -r se sub-trees bhi khul kar flat list.
VARIATIONS:         -r (recursive), -l (size), HEAD:path (sub-tree directly)
REAL-WORLD USE CASE:"Is release/commit mein kaunsi files thi" verify karna.
COMMON ERRORS:      tree-ish aur blob mein confusion; -r bhool jaana (sub-folders chhup jaate).
BEST PRACTICES:     Poore project ke liye -r; specific folder ke liye HEAD:folder.
```

### 8–11. Demo
```bash
git ls-tree HEAD
```
```
100644 blob 3b18e512...    index.html
100644 blob 7c4a2b19...    contact.html
040000 tree 5d9f1a2b...    css
```
Recursive (sub-folders khul jaate):
```bash
git ls-tree -r HEAD
```
```
100644 blob 3b18e512...    index.html
100644 blob 7c4a2b19...    contact.html
100644 blob 8e2b0abc...    css/style.css
```
Seedha ek sub-folder:
```bash
git ls-tree HEAD:css
```
```
100644 blob 8e2b0abc...    style.css
```

---

## .git/ folder ke andar — Exploration

> ✅ **Sirf dekho, edit mat karo.** Yeh commands read-only hain.

```bash
ls -F .git/
```
```
HEAD          config        description   hooks/
index         info/         logs/         objects/      refs/
```

| Cheez | Kya hai |
|-------|---------|
| `HEAD` | Abhi kaunsi branch par ho (`ref: refs/heads/main`) |
| `config` | Repo settings (remote url, user, etc.) |
| `index` | Staging area (binary) |
| `objects/` | **Saare blobs/trees/commits** (SHA ke hisaab se) |
| `refs/heads/` | Branch pointers (har file = ek commit SHA) |
| `refs/tags/` | Tag pointers |
| `logs/` | reflog data (M15) |
| `hooks/` | Automation scripts (M18) |

### HEAD dekho
```bash
cat .git/HEAD
```
```
ref: refs/heads/main
```

### Branch pointer ek file hai
```bash
cat .git/refs/heads/main
```
```
e5f6a7b8c9d0e1f2a3b4c5d6e7f8a9b0c1d2e3f4
```
> Branch = ek file jisme ek commit SHA. Bas itna!

### objects/ ka layout
```bash
ls .git/objects/
```
```
3b/  5d/  7c/  8e/  9a/  a1/  e5/  info/  pack/
```
> SHA ke **pehle 2 characters** = folder naam, **baaki 38** = file naam. E.g. `e5f6a7b...` → `.git/objects/e5/f6a7b...`. (Puraane objects `pack/` mein compress ho jaate.)

### Sab objects ek saath (bonus command)
```bash
git cat-file --batch-all-objects --batch-check
```
```
3b18e512... blob 284
7c4a2b19... blob 512
9a0b1c2d... tree 101
e5f6a7b8... commit 231
```

---

## Detached HEAD — poora concept

Normally `HEAD` ek **branch** ko point karta. Jab aap seedha ek **commit ya tag** checkout karte ho, HEAD us commit ko **direct** point karne lagta — isko **detached HEAD** kehte hain.

```bash
git checkout v1.0.0
```
```
Note: switching to 'v1.0.0'.
You are in 'detached HEAD' state. You can look around, make experimental
changes and commit them, and you can discard any commits you make in this
state without impacting any branches by switching back to a branch.

HEAD is now at e5f6a7b feat: add contact form with label and validation
```

### Diagram — attached vs detached
```
ATTACHED (normal):            DETACHED:
  HEAD → main → e5f6a7b         HEAD ─────────► e5f6a7b
                                (kisi branch par nahi, seedha commit par)
```

- ✅ Yahan dekh-padh sakte ho, experiment commit bhi — par wo **kisi branch se judi nahi**.
- ⚠️ **Warning:** Detached HEAD par kiye commits, branch par wapas jaate hi "orphan" ho jaate (sirf reflog se milenge). Rakhna ho to pehle branch banao:
```bash
git switch -c experiment       # yahan se branch bana lo
```
- Wapas normal par:
```bash
git switch main
```

---

# 📝 PRACTICE PACK — Module 16

### A) 5 MCQ
1. File ka **naam** kis object mein store hota hai?
   a) blob  b) tree  c) commit  d) tag

2. Ek branch (`main`) asal mein kya hai?
   a) ek folder  b) ek file jisme ek commit ka SHA  c) ek database table  d) ek blob

3. Content badalne par uska SHA hash kya hoga?
   a) wahi rahega  b) bilkul alag ho jaayega  c) +1 ho jaayega  d) khali ho jaayega

4. `HEAD` detached kab hota hai?
   a) branch switch par  b) seedha ek commit/tag checkout par  c) commit karne par  d) push par

5. `git cat-file -p HEAD` ke output mein top line kya point karti?
   a) ek blob  b) ek tree (snapshot)  c) ek branch  d) reflog

### B) 3 Command Exercises
1. `git cat-file -p HEAD` → us commit ka tree → ek blob — teeno chain follow karke `index.html` ka content nikaalo.
2. `echo "test" | git hash-object --stdin` chala kar hash dekho; content thoda badal kar dobara chala kar confirm karo ki hash alag hai.
3. `git ls-tree -r HEAD` se poore project ki saari files ki listing nikaalo.

### C) 2 Debugging Questions
1. `git checkout v1.0.0` ke baad commit kiya, phir `git switch main` kiya — commit "gayab". Kahan gaya aur kyun? Recover kaise?
2. `git cat-file -p <sha>` par "fatal: Not a valid object name" aaya. Do common wajah?

### D) 1 Real-World Scenario
Ek interviewer poochta hai: "Git internally ek commit ko kaise store karta hai? blob, tree, commit ka relation samjhao." Aap `student-portfolio` ke example se (cat-file chain) 4-5 line mein samjhao.

### E) 1 Practical Assignment
`student-portfolio` repo mein: (a) `git cat-file -p HEAD` se commit → tree → blob chain explore karke ek file ka content tak pahuncho; (b) `.git/HEAD` aur `.git/refs/heads/main` cat karke dikhao ki branch ek SHA-wali file hai; (c) `.git/objects/` ka layout dekho aur ek object ka folder/file naam SHA se match karao; (d) `git checkout v1.0.0` se detached HEAD mein jao, warning note karo, phir `git switch main` se wapas aao. Har step ka output likho.

---

## ✅ ANSWER KEY — Module 16

**MCQ:** 1-b (naam tree mein, content blob mein), 2-b, 3-b, 4-b, 5-b

**Command Exercises:**
1. `git cat-file -p HEAD` → tree SHA copy → `git cat-file -p <tree>` → `index.html` ka blob SHA → `git cat-file -p <blob>` = content.
2. Pehla content ka hash note karo; content badal kar (e.g. "test2") dobara `hash-object` → alag 40-char hash. (Thoda sa change = poora alag hash.)
3. `git ls-tree -r HEAD` — flat list of saari files with blob SHAs.

**Debugging:**
1. Wo commit detached HEAD par bana tha, kisi branch se juda nahi — branch par wapas jaate hi orphan ho gaya. Recover: `git reflog` se uska SHA dhoondo → `git switch -c saved <sha>`. (Isliye detached par commit karne se pehle branch banao.)
2. (i) Galat/typo SHA, (ii) short SHA jo unique nahi / object exist hi nahi karta (e.g. `hash-object` `-w` ke bina store hua hi nahi).

**Scenario (model answer):** Git har file ka content ek **blob** mein rakhta (naam nahi). Ek **tree** folder ko represent karta — usme file-naam + blob SHA + sub-tree pointers. Ek **commit** top root tree (poora snapshot) + parent commit + author + message ko point karta. `git cat-file -p HEAD` se commit dikhta → usme tree SHA → `cat-file -p <tree>` se files/blobs → `cat-file -p <blob>` se content. Sab SHA-addressed, isliye same content = same object (reuse).

**Assignment:** Check — (a) blob tak pahunch kar content; (b) `.git/HEAD` = `ref: refs/heads/main`, `refs/heads/main` = 40-char SHA; (c) SHA ke pehle 2 char = objects/ ka folder; (d) detached HEAD warning + `git switch main` se attached wapas.
