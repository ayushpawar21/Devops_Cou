# Module 13 — Stashing (Adhoora Kaam Side Mein Rakhna)

> **Level 4 — Advanced Git**
> Project: **`student-portfolio`**
> Language: **Simple Hinglish**

---

## Module ka Goal

Kabhi aisa hota hai: aap ek file pe kaam kar rahe ho, aadha ho chuka hai (abhi commit karne layak nahi), aur achanak koi **urgent** kaam aa jaata hai jo kisi aur branch pe karna hai. Ab dikkat — adhoora kaam commit karo to history gandi, aur branch switch karo to Git rok deta hai ya changes saath le jaata hai.

**Solution: `git stash`** — adhoore changes ko ek side "drawer" mein safe rakh do, working directory saaf ho jaaye, urgent kaam karo, phir wapas aa ke changes nikaal lo.

Is module ke baad aap jaanoge:
- Adhoore changes ko side mein rakhna → `git stash` / `git stash push`
- Saare stash dekhna → `git stash list`
- Kisi stash ka content dekhna → `git stash show`
- Stash wapas lagana (list mein rakh ke) → `git stash apply`
- Stash wapas lagana (list se hata ke) → `git stash pop`
- Ek stash hatana → `git stash drop`
- Saare stash saaf karna → `git stash clear`
- `apply` vs `pop` ka farak

> **Good news:** Stash **destructive nahi** hai jab tak aap khud `drop`/`clear`/`pop` na karo. Yeh aapke changes ko **save** karta hai, delete nahi.

---

## Stash Kya Hai? (Concept)

Stash ek **last-in-first-out (LIFO) stack** hai jisme Git aapke un-committed changes (staged + un-staged) ko ek temporary "commit jaisi" cheez bana ke rakh deta hai. Working directory wapas clean (HEAD jaisi) ho jaati hai.

```
┌──────────────────────────┐
│  Working Directory        │   git stash    ┌──────────────────────┐
│  (adhoore changes)        │ ─────────────► │  Stash Stack          │
│                           │                │  stash@{0}  ← newest  │
│  (ab clean ho gayi)       │ ◄───────────── │  stash@{1}            │
└──────────────────────────┘  git stash pop  │  stash@{2}  ← oldest  │
                                             └──────────────────────┘
```

---

## Hamara Scenario (Continuity — `student-portfolio`)

Aap `student-portfolio` ki **`main`** branch pe `contact.html` mein ek contact form bana rahe ho. Kaam **aadha** hua hai — abhi commit karne layak nahi.

Tabhi team lead ka message: *"`index.html` ke heading mein ek typo hai, production pe dikh raha hai — ABHI fix karo!"*

Problem: aap adhoore `contact.html` ke saath na commit karna chahte ho, na woh urgent fix ke beech aaye. **`git stash`** exactly isi ke liye hai. Chalo poora flow karte hain.

---

# COMMAND 1 — `git stash`

```
COMMAND:            git stash
PURPOSE:            Working directory ke sare un-committed changes (staged + un-staged) ko ek side stack mein safe rakh ke working dir clean karna.
WHY:                Jab adhoora kaam chhod ke turant kisi aur cheez pe switch karna ho, bina adhoora commit kiye.
```

### 2. Command Introduction
`git stash` aapke tracked files ke saare un-committed changes ko utha kar ek stash entry (`stash@{0}`) mein daal deta hai, aur working directory ko last commit (HEAD) jaisi clean kar deta hai.

### 3. Why Do We Need This?
Aadhe kaam ko commit karna history gandi karta hai. Branch switch karne par Git ya to rokta hai ya changes ghsit ke le jaata hai. Stash saaf solution hai — changes safe, working dir clean.

### 4. Real-Life Analogy
Aap khaana bana rahe ho (aadhi tayari), achanak doorbell. Aap aadhi tayari ko **ek dhakkan-wale box mein** daal ke fridge (stash) mein rakh dete ho, kitchen saaf karte ho, mehmaan dekh ke wapas aa ke box nikaal ke wahi se shuru kar dete ho.

### 5. Command Syntax
```
git stash
```

### 6. Syntax Breakdown
- `git stash` → shortcut for `git stash push`. Tracked files ke changes ko stash mein daalta hai.
- (By default **untracked** aur **ignored** files ko chhod deta hai — unke liye flags neeche.)

### 7. Prerequisites
- Repo mein kam se kam ek commit ho (HEAD exist kare).
- Kuch un-committed changes hon (warna "No local changes to save").

### 8. Before Executing (BEFORE STATE)
Aap `main` pe ho, `contact.html` aadha edit kiya hua hai:
```bash
git status
```
```
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   contact.html

no changes added to commit (use "git add" and/or "git commit -a")
```

### 9. Exact Terminal Command
```bash
git stash
```

### 10. Expected Terminal Output
```
Saved working directory and index state WIP on main: b7e4d02 Add about page
```

### 11. After Executing (AFTER STATE)
Working directory ab clean:
```bash
git status
```
```
On branch main
nothing to commit, working tree clean
```
`contact.html` wapas HEAD wali halat mein, aur aapka adhoora kaam stash mein safe. Ab aap urgent fix kar sakte ho.

### 12. Internal Working
Git do (ya zyada) internal commits banata hai jo aapke working-dir aur index ki state capture karte hain, aur unhe `refs/stash` (ek special stack ref) pe push kar deta hai. Phir working dir ko HEAD pe reset karta hai. Changes delete nahi hote — bas side mein park ho jaate hain.

### 13. Visual Flow
```
Before:  main (HEAD) + contact.html MODIFIED
            │  git stash
            ▼
After:   main (HEAD) clean          stash@{0} = {contact.html ka adhoora kaam}
```

### 14. Command Variations
| Command | Kya karti hai |
|---------|---------------|
| `git stash` | Tracked changes stash (basic) |
| `git stash -u` / `--include-untracked` | Untracked files bhi stash mein |
| `git stash -a` / `--all` | Untracked + ignored files bhi |
| `git stash -k` / `--keep-index` | Staged changes working dir mein rakho, baaki stash |
| `git stash -m "msg"` | Naam/message ke saath stash (push ka form) |

### 15. Real-World Use Case
Developer feature pe kaam kar raha, achanak production hotfix aa gaya. `git stash` → hotfix branch pe fix → wapas feature branch pe `git stash pop`. Roz ka scene.

### 16. Common Mistakes
- ❌ Soch kar ki `git stash` **untracked (nayi)** files bhi lega — default mein nahi! Un ke liye `-u`.
- ❌ Bahut saare stash bana ke bhool jaana (naam na dena) — baad mein pata nahi chalta kaunsa kya tha.

### 17. Troubleshooting
```
No local changes to save
```
Matlab koi tracked change nahi tha (ya sab untracked tha). Untracked ke liye `git stash -u`.

### 18. ✅ Risk & Recovery
> **⚠️ Risk:** `git stash` khud **SAFE** hai — changes delete nahi hote, park hote hain. Bs dhyaan: default mein **untracked files stash nahi hoti** — woh working dir mein hi reh jaati hain (aur branch switch pe saath aa sakti hain).
>
> **Recovery:** Galti se stash ho gaya? `git stash pop` se wapas. Stash list se galti se gaya (drop)? `git fsck --unreachable | grep commit` se stash commit dhoond ke `git stash apply <SHA>` try kar sakte ho (advanced).

### 19. Student Practice
- **Easy:** `index.html` edit karo (stage mat karo), `git stash` karke `git status` se clean dekho.
- **Medium:** Ek tracked + ek untracked file banao, `git stash` phir `git stash -u` ka farak dekho.
- **Challenging:** `git stash -k` chala ke dekho staged changes kaise bache rehte hain.

### 20. Interview Preparation
- **Q:** `git stash` kya karti hai? **A:** Un-committed tracked changes ko side stack mein safe rakh ke working dir clean karti hai.
- **Q:** Untracked files stash hoti hain? **A:** Default mein nahi; `-u` chahiye.
- **Q:** Stash kab use karein? **A:** Jab adhoore kaam ko commit kiye bina branch switch/urgent kaam karna ho.
- **Scenario:** Feature aadha, urgent hotfix aa gaya. **A:** `git stash` → fix → `git stash pop`.

---

# COMMAND 2 — `git stash push`

```
COMMAND:            git stash push [-m "message"] [files...]
PURPOSE:            Stash karne ka poora/explicit form — isse message de sakte ho aur specific files hi stash kar sakte ho.
WHY:                Jab stash ko naam dena ho (baad mein pehchaan ke liye) ya sirf kuch hi files stash karni hon.
```

### 2. Command Introduction
`git stash push` asli (full) command hai; `git stash` uska shortcut. `push` form se aap **message** (`-m`) de sakte ho aur **specific file paths** choose kar sakte ho.

### 3. Why Do We Need This?
Kai stash ho to bina naam ke `WIP on main...` sab same lagte hain. `-m "contact form half done"` se baad mein turant pehchaan. Aur sirf 1-2 files stash karni ho to paths de do.

### 4. Real-Life Analogy
Fridge mein box rakha par us par **sticky note** (label) laga diya — "aadha contact form". Baad mein pata rehta hai kaunse box mein kya hai.

### 5. Command Syntax
```
git stash push [-m "message"] [-- <file paths>]
```

### 6. Syntax Breakdown
- `git stash push` → full stash command.
- `-m "message"` → stash ko ek pehchaan-wala message dena.
- `-- <file paths>` → sirf yeh files stash karo (baaki chhod do). `--` paths ko options se alag karta hai.
- Flags same as `git stash`: `-u`, `-a`, `-k`.

### 7. Prerequisites
- Un-committed changes hon.

### 8. Before Executing (BEFORE STATE)
Aap `contact.html` (form) aur `style.css` (alag chhota tweak) dono edit kar chuke ho, par sirf **contact.html** ko ek named stash mein daalna chahte ho:
```bash
git status -s
```
```
 M contact.html
 M style.css
```

### 9. Exact Terminal Command
```bash
git stash push -m "contact form half done" contact.html
```

### 10. Expected Terminal Output
```
Saved working directory and index state On main: contact form half done
```

### 11. After Executing (AFTER STATE)
```bash
git status -s
```
```
 M style.css
```
Sirf `contact.html` stash hua (named), `style.css` abhi bhi working dir mein modified. Verify:
```bash
git stash list
```
```
stash@{0}: On main: contact form half done
```
Dekho — proper naam dikh raha hai, `WIP on...` nahi.

### 12. Internal Working
`git stash push` wahi internal stash-commit banata hai, par aapka custom message us commit ke subject mein daal deta hai. Path diye hon to sirf un paths ke changes capture karta hai.

### 13. Visual Flow
```
Working dir: [contact.html, style.css modified]
     │  git stash push -m "..." contact.html
     ▼
stash@{0} = {contact.html}   |   Working dir: [style.css still modified]
```

### 14. Command Variations
| Command | Kya karti hai |
|---------|---------------|
| `git stash push -m "msg"` | Named stash (saari tracked changes) |
| `git stash push file1 file2` | Sirf yeh files stash |
| `git stash push -u -m "msg"` | Untracked bhi + named |
| `git stash push -p` | Patch mode — chun-chun ke hunks stash |

### 15. Real-World Use Case
Ek hi working dir mein do alag kaam chal rahe hain; developer sirf ek feature ke files ko named stash karta hai taaki doosre pe focus ho.

### 16. Common Mistakes
- ❌ Message bhoolna jab bahut stash hon — baad mein confusion.
- ❌ Path dete waqt `--` galat jagah — agar file ka naam option jaisa ho to `--` zaroori.

### 17. Troubleshooting
Agar diya path match na kare: `error: pathspec '...' did not match`. File naam/path check karo (`git status -s`).

### 18. ✅ Risk & Recovery
> **⚠️ Risk:** `git stash push` **SAFE** — changes save hote hain, delete nahi.
>
> **Recovery:** `git stash pop`/`apply` se wapas. Named hone se recovery aasan — list mein pehchaan jaldi hoti hai.

### 19. Student Practice
- **Easy:** Ek file edit karke `git stash push -m "my first named stash"`, phir `git stash list` dekho.
- **Medium:** Do files edit karo, sirf ek ko `git stash push <file>` se stash karo.
- **Challenging:** `git stash push -p` se ek hi file ke kuch hunks stash karo, baaki chhodo.

### 20. Interview Preparation
- **Q:** `git stash` aur `git stash push` mein farak? **A:** `git stash` shortcut hai; `push` full form jisme message aur specific files de sakte ho.
- **Q:** Stash ko naam kaise dein? **A:** `git stash push -m "message"`.
- **Q:** Sirf ek file stash? **A:** `git stash push <file>`.
- **Scenario:** Ek working dir, do unrelated changes, ek ko alag rakhna. **A:** `git stash push -m "..." <us-feature-ki-files>`.

---

# COMMAND 3 — `git stash list`

```
COMMAND:            git stash list
PURPOSE:            Abhi tak banaye saare stashes ki list dikhana (newest sabse upar = stash@{0}).
WHY:                Ek se zyada stash hon to pata karna kaun-kaunse hain aur kaunsa lagana/hataana hai.
```

### 2. Command Introduction
`git stash list` stash stack ki saari entries dikhata hai — har ek ko `stash@{n}` index milta hai, `stash@{0}` sabse naya.

### 3. Why Do We Need This?
Apply/pop/drop karne se pehle pata to ho ki kaunse stash hain aur unke index kya hain.

### 4. Real-Life Analogy
Fridge khol ke dekhna kitne labelled box rakhe hain aur konse mein kya hai.

### 5. Command Syntax
```
git stash list
```

### 6. Syntax Breakdown
- `git stash list` → stashes ki list. Har line: `stash@{index}: <branch/message>`.

### 7. Prerequisites
- Kam se kam ek stash bana ho (warna khaali output).

### 8. Before Executing (BEFORE STATE)
Humne do stash bana rakhe hain (ek named, ek basic).

### 9. Exact Terminal Command
```bash
git stash list
```

### 10. Expected Terminal Output
```
stash@{0}: On main: contact form half done
stash@{1}: WIP on main: b7e4d02 Add about page
```

### 11. After Executing (AFTER STATE)
Koi change nahi — yeh **read-only** command hai. Ab aap jaante ho `stash@{0}` named hai, `stash@{1}` basic.

### 12. Internal Working
Git `refs/stash` reflog ko padh ke har entry list karta hai, newest pehle.

### 13. Visual Flow
```
refs/stash (stack):
   stash@{0}  ← newest (sabse pehle pop hoga)
   stash@{1}
   stash@{2}  ← oldest
```

### 14. Command Variations
| Command | Kya karti hai |
|---------|---------------|
| `git stash list` | Saare stash |
| `git stash list --stat` | Har stash ke saath changed-files ka summary |
| `git stash list -p` | Har stash ka poora diff |

### 15. Real-World Use Case
Hafte bhar mein kai stash ban gaye; developer `git stash list` se review karta hai kaunse abhi relevant hain, baaki `drop`.

### 16. Common Mistakes
- ❌ Index galat padhna — `stash@{0}` **newest** hai, oldest nahi.
- ❌ Khaali output dekh ke ghabrana — matlab koi stash nahi (ya galat repo).

### 17. Troubleshooting
Khaali output = koi stash nahi. Galat repo/folder mein to nahi ho? `pwd` check karo.

### 18. ✅ Risk & Recovery
> **⚠️ Risk:** `git stash list` **bilkul safe** (read-only) — kuch badalti nahi.
>
> **Recovery:** N/A — koi change hi nahi karti.

### 19. Student Practice
- **Easy:** Do stash banao, `git stash list` se dono dekho.
- **Medium:** `git stash list --stat` se dekho kaunse stash mein kaunsi files hain.
- **Challenging:** `git stash list -p` se ek stash ka poora diff padho.

### 20. Interview Preparation
- **Q:** Newest stash ka index? **A:** `stash@{0}`.
- **Q:** Stash list ke sath files dekhni ho? **A:** `git stash list --stat`.
- **Q:** List command kuch change karti hai? **A:** Nahi, read-only.
- **Scenario:** 5 stash hain, pata karna kaun-kaunse abhi kaam ke. **A:** `git stash list --stat` se review.

---

# COMMAND 4 — `git stash show`

```
COMMAND:            git stash show [stash@{n}]
PURPOSE:            Kisi stash mein kya changes hain — summary ya poora diff — dekhna, bina usse apply kiye.
WHY:                Apply/pop se pehle confirm karna ki is stash mein waqai wahi changes hain jo chahiye.
```

### 2. Command Introduction
`git stash show` ek stash ke changes ka summary (kaunsi file, kitni lines) dikhata hai. `-p` ke saath poora diff.

### 3. Why Do We Need This?
Galat stash apply karne se bachne ke liye — pehle jhaank ke dekh lo ki andar kya hai.

### 4. Real-Life Analogy
Box kholne se pehle label + halka sa jhaank ke confirm karna ki yahi box chahiye tha.

### 5. Command Syntax
```
git stash show [-p] [stash@{n}]
```

### 6. Syntax Breakdown
- `git stash show` → default `stash@{0}` ka summary.
- `stash@{n}` → kaunsa stash (na do to `stash@{0}`).
- `-p` → patch/diff (poora content).

### 7. Prerequisites
- Kam se kam ek stash ho.

### 8. Before Executing (BEFORE STATE)
```bash
git stash list
```
```
stash@{0}: On main: contact form half done
```

### 9. Exact Terminal Command
```bash
git stash show stash@{0}
```

### 10. Expected Terminal Output
```
 contact.html | 8 ++++++++
 1 file changed, 8 insertions(+)
```
Poora diff chahiye to:
```bash
git stash show -p stash@{0}
```
```
diff --git a/contact.html b/contact.html
index 3c1a2b4..9d7e5f6 100644
--- a/contact.html
+++ b/contact.html
@@ -10,6 +10,14 @@
   <h1>Contact Me</h1>
+  <form action="#" method="post">
+    <label>Name</label>
+    <input type="text" name="name">
+    <label>Email</label>
+    <input type="email" name="email">
+    <button type="submit">Send</button>
+  </form>
```

### 11. After Executing (AFTER STATE)
Koi change nahi — read-only. Aapko ab confirm ho gaya is stash mein contact form ka code hai.

### 12. Internal Working
Git stash-commit aur uske parent ka diff compute kar ke dikhata hai (default summary, `-p` se full patch).

### 13. Visual Flow
```
stash@{0}  ──(diff vs parent)──►  summary / full patch (screen pe)
```

### 14. Command Variations
| Command | Kya karti hai |
|---------|---------------|
| `git stash show` | `stash@{0}` ka summary |
| `git stash show -p` | `stash@{0}` ka poora diff |
| `git stash show stash@{1}` | Specific stash ka summary |
| `git stash show -u stash@{0}` | Untracked files bhi diff mein |

### 15. Real-World Use Case
Kai stash ke beech sahi wala pehchaanne ke liye developer `-p` se content verify karta hai, phir apply.

### 16. Common Mistakes
- ❌ `-p` bina sirf summary dekh ke apply kar dena, phir galat changes aa jaana.
- ❌ Index galat dena (`stash@{2}` jo exist nahi karta).

### 17. Troubleshooting
```
fatal: log for 'stash' only has 1 entries
```
Matlab aapne aisa index maanga jo exist nahi karta. `git stash list` se valid index dekho.

### 18. ✅ Risk & Recovery
> **⚠️ Risk:** `git stash show` **safe** (read-only).
>
> **Recovery:** N/A.

### 19. Student Practice
- **Easy:** `git stash show` se top stash ka summary dekho.
- **Medium:** `git stash show -p stash@{0}` se poora diff padho.
- **Challenging:** Do stash ke diff compare karke batao kaunsa apply karna hai.

### 20. Interview Preparation
- **Q:** Stash ka content apply kiye bina kaise dekhein? **A:** `git stash show -p stash@{n}`.
- **Q:** Default kaunsa stash dikhata? **A:** `stash@{0}`.
- **Q:** Summary vs full diff? **A:** bina `-p` summary; `-p` se full patch.
- **Scenario:** 3 stash, pata nahi kaunse mein form code hai. **A:** Har ek pe `git stash show -p` se verify.

---

# COMMAND 5 — `git stash apply`

```
COMMAND:            git stash apply [stash@{n}]
PURPOSE:            Stash ke changes ko wapas working directory mein lagana, PAR stash list mein usse RAKHNA (delete nahi).
WHY:                Jab wahi changes ek se zyada branch/jagah pe lagane hon, ya safety ke liye stash ko backup rakhna ho.
```

### 2. Command Introduction
`git stash apply` chosen stash (default `stash@{0}`) ke changes ko working dir pe laga deta hai, lekin stash entry **stack mein bani rehti hai** — baad mein dobara use ya `drop` kar sakte ho.

### 3. Why Do We Need This?
Agar changes galat branch pe apply ho gaye, ya ek hi stash do jagah chahiye, to stash bacha rehna chahiye. `apply` yahi deta hai — safe, repeatable.

### 4. Real-Life Analogy
Fridge se box nikaal ke khaana plate mein daala, par **box wapas fridge mein rakh diya** (abhi aur chahiye ho sakta hai). Khaana lag gaya, box bhi bacha.

### 5. Command Syntax
```
git stash apply [stash@{n}]
```

### 6. Syntax Breakdown
- `git stash apply` → `stash@{0}` apply, stash list mein rehta hai.
- `stash@{n}` → specific stash apply.

### 7. Prerequisites
- Target branch/working dir pref clean ho (conflict se bachne ke liye).
- Kam se kam ek stash ho.

### 8. Before Executing (BEFORE STATE)
Urgent `index.html` fix ho ke commit ho gaya. Ab aap wapas `main` pe apna contact-form kaam chahte ho. (Working dir clean.)
```bash
git stash list
```
```
stash@{0}: On main: contact form half done
```
```bash
git status
```
```
On branch main
nothing to commit, working tree clean
```

### 9. Exact Terminal Command
```bash
git stash apply stash@{0}
```

### 10. Expected Terminal Output
```
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   contact.html

no changes added to commit (use "git add" and/or "git commit -a")
```

### 11. After Executing (AFTER STATE)
Contact-form ke changes wapas `contact.html` mein. PAR:
```bash
git stash list
```
```
stash@{0}: On main: contact form half done
```
Stash **abhi bhi list mein hai** (apply ne delete nahi kiya). Yeh `apply` ka khaas point hai.

### 12. Internal Working
Git stash-commit ka diff working dir pe apply karta hai (merge jaisa). Stash ref ko touch nahi karta — isliye entry bani rehti hai.

### 13. Visual Flow
```
stash@{0} ──apply──► Working Directory (changes wapas)
     │
     └── stash@{0} abhi bhi stack mein (bacha hua) ✅
```

### 14. Command Variations
| Command | Kya karti hai |
|---------|---------------|
| `git stash apply` | `stash@{0}` apply (list mein rahe) |
| `git stash apply stash@{2}` | Specific stash apply |
| `git stash apply --index` | Staged changes ko bhi staged hi restore karo |

### 15. Real-World Use Case
Ek experimental change ko do alag branches pe try karna — `apply` se pehli branch pe lagao, test karo, doosri pe bhi lagao (stash bacha rehta hai).

### 16. Common Mistakes
- ❌ Soch kar ki apply stash hata bhi deta hai — nahi, woh `pop` karta hai. Apply ke baad stash **reh jaata** hai (jama hota rehta agar bar-bar apply karo).
- ❌ Dirty working dir pe apply karke conflict mein phasna.

### 17. Troubleshooting
```
CONFLICT (content): Merge conflict in contact.html
```
Matlab working dir ke current content se stash ka change takra gaya. Conflict markers (`<<<<<<<`) resolve karo, `git add`, phir aage badho. Apply fail ho to bhi (good news) stash list mein bacha rehta hai.

### 18. ✅ Risk & Recovery
> **⚠️ Risk:** `git stash apply` kaafi **SAFE** hai — stash bacha rehta hai, isliye changes do baar mil sakte hain. Sirf conflict aa sakta hai agar working dir dirty ho.
>
> **Recovery:** Apply galat laga? Working dir ke changes `git restore .` se hata do — stash abhi bhi list mein hai, dobhara soch ke apply kar sakte ho.

### 19. Student Practice
- **Easy:** Ek stash banao, `git stash apply` karke `git stash list` se confirm karo ki woh abhi bhi hai.
- **Medium:** Ek stash ko do branches pe apply karo (apply ki wajah se possible).
- **Challenging:** `--index` ke saath apply karke dekho staged state bhi restore hoti hai.

### 20. Interview Preparation
- **Q:** `apply` ke baad stash list se hatta hai? **A:** Nahi, bana rehta hai.
- **Q:** Ek stash do jagah chahiye to? **A:** `git stash apply` (pop nahi).
- **Q:** Staged state bhi restore? **A:** `git stash apply --index`.
- **Scenario:** Same fix do branches pe. **A:** `apply` se dono pe lagao, kaam ke baad `drop`.

---

# COMMAND 6 — `git stash pop`

```
COMMAND:            git stash pop [stash@{n}]
PURPOSE:            Stash ke changes wapas working dir mein lagana AUR us stash ko stack se HATA dena (ek saath).
WHY:                Common case — kaam wapas uthana hai aur woh stash ab zaroorat nahi, to apply + drop ek command mein.
```

### 2. Command Introduction
`git stash pop` bilkul `apply` jaisa changes lagata hai, par **success pe us stash entry ko list se delete bhi kar deta hai**. Yani `apply + drop`.

### 3. Why Do We Need This?
Zyadatar baar aap stash ka kaam wapas uthate ho aur woh stash phir chahiye nahi hota — `pop` ek hi step mein changes bhi laga deta hai aur list bhi saaf.

### 4. Real-Life Analogy
Fridge se box nikaal ke khaana plate mein daala aur **khaali box kachre mein** (ab zaroorat nahi). Ek hi motion mein kaam.

### 5. Command Syntax
```
git stash pop [stash@{n}]
```

### 6. Syntax Breakdown
- `git stash pop` → `stash@{0}` apply + usse drop.
- `stash@{n}` → specific stash pop.

### 7. Prerequisites
- Working dir pref clean (conflict se bachne ke liye).
- Kam se kam ek stash.

### 8. Before Executing (BEFORE STATE)
(Yeh hamare scenario ka natural ending hai: urgent fix done, ab contact-form kaam wapas chahiye aur woh stash phir nahi chahiye.)
```bash
git stash list
```
```
stash@{0}: On main: contact form half done
```
```bash
git status
```
```
On branch main
nothing to commit, working tree clean
```

### 9. Exact Terminal Command
```bash
git stash pop
```

### 10. Expected Terminal Output
```
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   contact.html

no changes added to commit (use "git add" and/or "git commit -a")
Dropped refs/stash@{0} (a1f9c3d2e5b7083c9f4a6d1e8b2c5f70a9d3e4b1)
```
> Aakhiri line `Dropped refs/stash@{0} (...)` — yahi `apply` se farak hai. (SHA illustrative.)

### 11. After Executing (AFTER STATE)
Contact-form changes wapas `contact.html` mein AUR stash list ab khaali:
```bash
git stash list
```
```
(empty — kuch nahi)
```
Poora flow complete: **stash → switch/fix → wapas → pop**. Ab aap aaram se contact form poora karke commit kar sakte ho.

### 12. Internal Working
Git pehle stash-commit ka diff working dir pe apply karta hai; agar apply **safaltapoorvak** ho (koi conflict nahi) to stash ref se woh entry remove kar deta hai. Conflict ho to apply hota hai par entry **nahi** hatati (taaki kaam na khoye).

### 13. Visual Flow
```
stash@{0} ──pop──► Working Directory (changes wapas)
     │
     └── stash@{0} DROPPED (list se gaya) ✅  (sirf agar conflict nahi aaya)
```

### 14. Command Variations
| Command | Kya karti hai |
|---------|---------------|
| `git stash pop` | `stash@{0}` apply + drop |
| `git stash pop stash@{1}` | Specific stash pop |

### 15. Real-World Use Case
Roz ka sabse common stash flow: hotfix ke baad feature branch pe `git stash pop` se kaam exactly wahin se continue.

### 16. Common Mistakes
- ❌ Conflict ke baad maan lena ki stash drop ho gaya — **nahi hua** (conflict pe entry bachi rehti hai). Resolve karke manually `git stash drop` karna pad sakta hai.
- ❌ Jab changes multiple baar chahiye the tab `pop` kar dena (ab stash gaya) — aise case mein `apply` use karo.

### 17. Troubleshooting
```
CONFLICT (content): Merge conflict in contact.html
The stash entry is kept in case you need it again.
```
Conflict resolve karo (`<<<<<<<` markers), `git add contact.html`. Phir khud se decide karo stash hataana hai: `git stash drop`.

### 18. ✅ Risk & Recovery
> **⚠️ Risk:** `git stash pop` mild risk — **success pe stash delete** ho jaata hai. Agar pop ke baad working dir changes galti se `git restore` se uda do, to woh stash ab list mein nahi — wapas laana mushkil (fsck wala jugaad).
>
> **Recovery:** Agar pop ke turant baad laga ki galti, changes abhi working dir mein hain — unhe commit/re-stash kar lo. Agar stash SHA output mein dikha tha (`Dropped ... (a1f9c3d...)`), to `git stash apply a1f9c3d` se wapas la sakte ho (SHA isliye print hota hai!).

### 19. Student Practice
- **Easy:** Stash banao, `git stash pop` karke `git stash list` se confirm karo ki woh ab khaali hai.
- **Medium:** Pop ke output mein `Dropped ... (SHA)` dhoondo aur samjho woh kyun print hota hai.
- **Challenging:** Jaan-boojh ke conflict banao (file ko alag se edit karke pop), dekho stash conflict pe kyun nahi hatt-ta.

### 20. Interview Preparation
- **Q:** `pop` aur `apply` mein core farak? **A:** `pop` = apply + stash list se drop; `apply` = sirf apply (stash bacha rehta).
- **Q:** Conflict pe `pop` stash hataata hai? **A:** Nahi — conflict pe entry safe rehti hai.
- **Q:** Pop ki galti recover? **A:** Output wala SHA le ke `git stash apply <SHA>`.
- **Scenario:** Hotfix ke baad feature wapas uthana, stash phir nahi chahiye. **A:** `git stash pop`.

---

# `git stash apply` vs `git stash pop` — Side by Side (Zaroori Comparison)

| Pehlu | `git stash apply` | `git stash pop` |
|-------|-------------------|-----------------|
| Changes working dir mein laata? | Haan | Haan |
| Stash list mein rehta? | **Haan (bacha rehta)** | **Nahi (drop ho jaata)** — agar conflict na ho |
| Kab use karein | Same changes dobara/kai jagah chahiye; safety backup | Ek baar kaam wapas uthana, stash ab bekaar |
| Conflict pe | Stash bacha rehta | Stash bhi bacha rehta (success pe hi drop) |
| Ek line | "Lagao par box fridge mein rakho" | "Lagao aur khaali box phenko" |

**Rule of thumb:** Sure ho ki stash dobara nahi chahiye → `pop`. Thoda bhi shaq/backup chahiye → `apply` (phir khud `drop`).

---

# COMMAND 7 — `git stash drop`

```
COMMAND:            git stash drop [stash@{n}]
PURPOSE:            Ek specific stash entry ko stack se hatana (uske changes apply kiye bina).
WHY:                Jo stash ab kaam ka nahi (purana/galat) usse saaf karna, taaki list clean rahe.
```

### 2. Command Introduction
`git stash drop` ek chosen stash (default `stash@{0}`) ko list se delete kar deta hai. Changes apply nahi hote — bas woh stash entry chali jaati hai.

### 3. Why Do We Need This?
Kuch stash purane/useless ho jaate hain. Unhe rakhna confusion badhaata hai. `drop` se ek-ek karke saaf.

### 4. Real-Life Analogy
Fridge ka ek purana box jisme ab kaam ka kuch nahi — usse kachre mein daal diya (sirf wahi box, baaki safe).

### 5. Command Syntax
```
git stash drop [stash@{n}]
```

### 6. Syntax Breakdown
- `git stash drop` → `stash@{0}` delete.
- `stash@{n}` → specific stash delete.

### 7. Prerequisites
- Kam se kam ek stash.

### 8. Before Executing (BEFORE STATE)
```bash
git stash list
```
```
stash@{0}: On main: old experiment (ab zaroorat nahi)
stash@{1}: On main: contact form half done
```

### 9. Exact Terminal Command
```bash
git stash drop stash@{0}
```

### 10. Expected Terminal Output
```
Dropped stash@{0} (f2d9a71c8e4b3056a1f7c9d2e6b8043a5c1e9f7d)
```

### 11. After Executing (AFTER STATE)
```bash
git stash list
```
```
stash@{0}: On main: contact form half done
```
Purana experiment stash gaya; baaki stash ka index ek upar shift ho gaya (pehle `stash@{1}` tha ab `stash@{0}`).

### 12. Internal Working
Git `refs/stash` reflog se us ek entry ko remove kar deta hai aur baaki entries ko renumber kar deta hai. Woh stash-commit object turant GC nahi hota (SHA output mein print hota hai, emergency recovery ke liye).

### 13. Visual Flow
```
Before:  stash@{0}(old)  stash@{1}(form)
             │  git stash drop stash@{0}
             ▼
After:   stash@{0}(form)            [old gaya, baaki shift]
```

### 14. Command Variations
| Command | Kya karti hai |
|---------|---------------|
| `git stash drop` | `stash@{0}` delete |
| `git stash drop stash@{2}` | Specific stash delete |

### 15. Real-World Use Case
`apply` se stash use karne ke baad (jo list mein reh gaya tha) developer usse `git stash drop` se manually saaf karta hai.

### 16. Common Mistakes
- ❌ Galat index drop karna (`stash@{0}` samajh ke zaroori wala uda dena). Pehle `git stash list` se confirm.
- ❌ Soch kar ki drop changes apply bhi karta hai — nahi, drop sirf delete.

### 17. Troubleshooting
```
error: refs/stash@{3} is not a valid reference
```
Galat index. `git stash list` se valid index dekho.

### 18. ⚠️ Risk & Recovery
> **⚠️ Risk:** `git stash drop` us stash ke changes ko list se hata deta hai — agar woh apply nahi kiye the to kaam "kho" sakta hai. Thoda careful.
>
> **Recovery:** Output mein jo SHA print hua (`Dropped stash@{0} (f2d9a71...)`) usse turant `git stash apply f2d9a71` ya `git branch rescue f2d9a71` se wapas la sakte ho (jab tak GC na ho). Isiliye drop ka SHA output copy kar lena achhi aadat hai.

### 19. Student Practice
- **Easy:** Do stash banao, ek ko `git stash drop stash@{1}` se hatao.
- **Medium:** Drop ke output wale SHA se usse `git stash apply <SHA>` se wapas laane ki koshish karo.
- **Challenging:** Drop ke baad baaki stash ke index kaise shift hue, `git stash list` se observe karo.

### 20. Interview Preparation
- **Q:** `drop` changes apply karta hai? **A:** Nahi, sirf stash entry delete.
- **Q:** Galti se drop hua, recover? **A:** Output ke SHA se `git stash apply <SHA>` (GC se pehle).
- **Q:** `pop` aur `drop` link? **A:** `pop` success = apply + drop; `drop` akela sirf delete.
- **Scenario:** 10 purane bekaar stash. **A:** Ek-ek `drop`, ya sab `git stash clear`.

---

# COMMAND 8 — `git stash clear` 🔴 DESTRUCTIVE

```
COMMAND:            git stash clear
PURPOSE:            SAARE stashes ko ek saath delete karna.
WHY:                Jab yakeen ho ki koi bhi stash ab kaam ka nahi aur list bilkul saaf karni ho.
```

> ### 🔴 WARNING
> `git stash clear` **saare** stashes ek jhatke mein delete kar deta hai, bina kuch poochhe. Koi confirmation nahi aati. Agar kisi stash mein zaroori adhoora kaam tha — woh chala jaayega (recovery mushkil). Chalane se pehle `git stash list` zaroor dekho.

### 2. Command Introduction
`git stash clear` poore stash stack ko khaali kar deta hai — ek, do ya pachaas, sab delete.

### 3. Why Do We Need This?
Bahut saare bekaar stash jama ho gaye aur ek-ek `drop` karna lamba hai — jab sure ho sab bekaar hain, to `clear` turant saaf.

### 4. Real-Life Analogy
Fridge ke **saare purane box** ek saath kachre mein daal dena — poori safai. Par pehle confirm kar lo koi zaroori box na ho!

### 5. Command Syntax
```
git stash clear
```

### 6. Syntax Breakdown
- `git stash clear` → saari stash entries delete. Koi argument/confirmation nahi.

### 7. Prerequisites
- Kuch stash hon (warna kuch nahi hota).

### 8. Before Executing (BEFORE STATE)
```bash
git stash list
```
```
stash@{0}: On main: temp try 1
stash@{1}: On main: temp try 2
stash@{2}: WIP on main: b7e4d02 Add about page
```
> ⚠️ Pehle verify karo in teeno mein koi zaroori kaam to nahi.

### 9. Exact Terminal Command
```bash
git stash clear
```

### 10. Expected Terminal Output
```
(no output)
```

### 11. After Executing (AFTER STATE)
```bash
git stash list
```
```
(empty — kuch nahi)
```
Saare stash gaye, stack khaali.

### 12. Internal Working
Git `refs/stash` ref ko poora remove kar deta hai. Stash-commit objects abhi bhi kuch samay GC se pehle database mein reh sakte hain, par `clear` unka SHA print nahi karta — isliye recovery sach mein mushkil.

### 13. Visual Flow
```
stash@{0}, stash@{1}, stash@{2}  ──git stash clear──►  (stack khaali 💥)
```

### 14. Command Variations
Koi flags nahi. Agar ek-ek delete chahiye to `git stash drop` use karo (zyada safe).

### 15. Real-World Use Case
Feature complete, kai temporary stash bache the jo ab bilkul bekaar — developer `git stash clear` se poori saafi karta hai.

### 16. Common Mistakes
- ❌ Bina `git stash list` dekhe `clear` chalana — zaroori stash gaya.
- ❌ `drop` ke bajaye `clear` use karna jab sirf ek hataana tha — baaki bhi gaye.

### 17. Troubleshooting
Clear ke baad kuch gaayab? `git fsck --unreachable | grep commit` se stash-jaise commits dhoond ke `git stash apply <SHA>` try kar sakte ho — par bina SHA ke yeh advanced aur uncertain hai. Isliye prevention hi best.

### 18. 🔴 Risk & Recovery
> **⚠️ Risk:** `git stash clear` **saare stash permanently** hata deta hai, bina SHA print kiye, bina confirmation. Recovery sabse mushkil is module mein (sirf `git fsck` wala jugaad, woh bhi GC se pehle).
>
> **Recovery:** Pakka recovery nahi. Last resort: `git fsck --unreachable | grep commit` → har candidate SHA pe `git stash show -p <SHA>` ya `git show <SHA>` dekho → sahi mile to `git stash apply <SHA>`. Isliye `clear` se pehle **hamesha `git stash list`** — yahi asli bachaav.

### 19. Student Practice
- **Easy:** Do-teen throwaway stash banao, `git stash list` dekho, phir `git stash clear`, phir list khaali confirm karo.
- **Medium:** `clear` ke bajaye socho — agar sirf ek hataana tha to kaunsi command? (`drop`)
- **Challenging:** `clear` ke baad `git fsck --unreachable | grep commit` chala ke dekho kya stash commits abhi bhi dikh rahe hain.

### 20. Interview Preparation
- **Q:** `clear` aur `drop` mein farak? **A:** `drop` ek stash hataata; `clear` saare.
- **Q:** `clear` ke baad recovery aasaan? **A:** Nahi — SHA print nahi hota, sirf `git fsck` wala uncertain jugaad.
- **Q:** `clear` se pehle best practice? **A:** `git stash list` se verify karo koi zaroori stash na ho.
- **Scenario:** Sirf ek bekaar stash hataana hai. **A:** `git stash drop stash@{n}` (clear nahi).

---

## 🧭 Module 13 — Decision Cheat-Sheet (Kab Kya Use Karein)

```
Mujhe stash ke saath...
│
├─ Adhoora kaam side mein rakhna (branch switch/urgent)   → git stash   (ya git stash push -u untracked ke liye)
├─ Named stash ya sirf kuch files                         → git stash push -m "msg" [files]
│
├─ Dekhna kaunse stash hain                               → git stash list
├─ Kisi stash ke andar kya hai (apply se pehle)           → git stash show -p stash@{n}
│
├─ Changes wapas lagana + stash RAKHNA (reuse/backup)     → git stash apply
├─ Changes wapas lagana + stash HATANA (ek baar)          → git stash pop
│
├─ Ek bekaar stash hataana                                → git stash drop stash@{n}
└─ SAARE stash hataana 🔴                                 → git stash clear  (pehle list dekho!)
```

---

## 📝 Module 13 — Practice Pack

### A. 5 MCQs
1. `git stash` by default kaunsi files ko stash **nahi** karta?
   - (a) Staged tracked (b) Un-staged tracked (c) **Untracked (nayi) files** (d) Koi nahi

2. `git stash apply` aur `git stash pop` mein core farak?
   - (a) apply conflict deta hai, pop nahi (b) **apply ke baad stash list mein rehta, pop ke baad (success pe) hat jaata** (c) pop safe, apply destructive (d) koi farak nahi

3. Stash ko naam/message dene ke liye?
   - (a) `git stash name` (b) **`git stash push -m "msg"`** (c) `git stash -n msg` (d) `git stash label`

4. Newest stash ka index kya hota hai?
   - (a) `stash@{last}` (b) `stash@{1}` (c) **`stash@{0}`** (d) `stash@{-1}`

5. Kaunsi command SAARE stash ek saath delete karti hai?
   - (a) `git stash drop` (b) **`git stash clear`** (c) `git stash pop --all` (d) `git stash remove`

### B. 3 Command-Based Exercises
1. `contact.html` ke adhoore changes ko `"contact form half done"` message ke saath stash karo.
2. Top stash ke andar kya changes hain woh **poore diff** ke saath dekho (apply kiye bina).
3. Stash ko wapas lagao aise ki woh stash list mein **bhi bacha rahe**.

### C. 2 Debugging Questions
1. Student: "Maine nayi file `form.js` banayi aur `git stash` chalaya, par branch switch karne par bhi `form.js` dikh rahi hai, stash mein nahi gayi. Kyun?"
2. Student: "`git stash pop` ke baad conflict aaya aur dobara `git stash list` dekha to stash abhi bhi wahan hai. Kya yeh bug hai?"

### D. 1 Real-World Scenario
Aap `main` pe `contact.html` ka form (aadha) bana rahe ho. Tabhi lead bolte hain `index.html` ke heading typo ka urgent fix chahiye. Poora flow commands ke saath likho: adhoora kaam safe rakhna → fix karna/commit → wapas aa ke kaam uthana. (Hint: stash → fix → pop.)

### E. 1 Practical Assignment
`student-portfolio` par:
1. `contact.html` edit karo, `git stash push -m "contact form"` se named stash banao.
2. `git stash list` + `git stash show -p stash@{0}` se verify karo.
3. `index.html` mein ek chhota fix karke commit karo.
4. `git stash apply` se kaam wapas lao, `git stash list` se confirm karo stash abhi bhi hai.
5. Phir `git stash drop` se usse saaf karo.
Har step ka output note karo aur ek line likho: `apply` ke bajaye `pop` kab use karte.

---

## ✅ Module 13 — ANSWER KEY

### A. MCQ Answers
1. **(c)** Untracked (nayi) files — default mein stash nahi hoti; `-u` chahiye.
2. **(b)** apply ke baad stash list mein rehta hai; pop success pe usse drop kar deta hai.
3. **(b)** `git stash push -m "msg"`.
4. **(c)** `stash@{0}` — newest.
5. **(b)** `git stash clear`.

### B. Command Exercise Answers
1. `git stash push -m "contact form half done" contact.html` (ya saari tracked ke liye bina file ke)
2. `git stash show -p stash@{0}`
3. `git stash apply` (pop nahi — taaki stash bacha rahe)

### C. Debugging Answers
1. `git stash` default mein **sirf tracked** files ke changes stash karta hai; `form.js` **untracked** (nayi, kabhi add nahi hui) thi isliye working dir mein hi reh gayi. Fix: `git stash -u` (ya `git stash push -u`) taaki untracked bhi stash ho.
2. Bug nahi — yeh expected behaviour hai. Jab `git stash pop` par **conflict** aata hai, Git stash entry ko **jaan-boojh ke bachaa ke rakhta hai** (taaki aapka kaam na khoye). Conflict resolve karo, `git add`, phir khud se `git stash drop` karo agar stash ab chahiye nahi.

### D. Scenario Answer
```bash
# 1. Adhoora contact-form kaam safe karo, working dir clean
git stash push -m "contact form half done"

# 2. Urgent fix (same ya hotfix branch pe) — yahan main pe hi
# index.html mein typo theek karo, phir:
git add index.html
git commit -m "Fix heading typo on homepage"
git push        # agar turant deploy chahiye

# 3. Apna adhoora kaam wapas uthao aur continue karo
git stash pop

# ab contact.html ke changes wapas working dir mein, stash khaali
```
Logic: stash ne adhoore kaam ko bina commit kiye safe rakha, working dir clean hua taaki urgent fix saaf alag commit bane, aur `pop` ne kaam wapas la ke stash saaf kar diya.

### E. Assignment — Expected Checkpoints
- Step 1 ke baad: `git status` clean; `git stash list` mein `stash@{0}: On main: contact form`.
- Step 2: `show -p` mein `contact.html` ka diff (form ka code) dikhe.
- Step 3: `git log --oneline` mein naya fix commit; stash par koi asar nahi.
- Step 4: `apply` ke baad `contact.html` modified; `git stash list` mein stash **abhi bhi** maujood (yahi apply ka point).
- Step 5: `drop` ke baad `git stash list` khaali.
- Reflection: `apply` tab jab stash dobara/kai jagah chahiye ya backup rakhna ho; `pop` jab ek hi baar kaam wapas uthana ho aur stash bekaar.

---

> **Pichla Module:** [Module 12 — Undoing Changes](./module-12-undoing-changes.md)
> **Agla Module:** [Module 14 — Rebase](./module-14-rebase.md) — commit history ko clean aur linear banana.
