# Assessments & Answer Keys

> Yeh file course ka **assessment plan** samjhaati hai: har lesson, module, aur level par kya test hota hai, aur **grading weights** kya hain. Saath mein ek **sample Level-1 checkpoint test + answer key** diya hai example ke taur par. Language simple Hinglish.

---

## 1. Assessment Philosophy

Is course ka maqsad sirf "pass" karna nahi — har student ko **confident, industry-ready** Git developer banana hai. Isliye assessments sirf yaad-dasht (memory) nahi, balki **samajh (understanding)**, **practical skill**, aur **problem-solving** ko test karte hain.

Har level mein chaar type ki cheezein check hoti hain:
- **Knowledge** — command kya karti hai, kyun.
- **Application** — sahi command sahi jagah chala paana.
- **Debugging** — error aaye to fix karna.
- **Scenario** — real-world situation mein sahi decision lena.

---

## 2. Assessment Structure (overview)

| Level | Kya hota hai | Kitni baar |
|-------|--------------|-----------|
| **Per Lesson** | 5 MCQ + 3 command exercises + 2 debugging + 1 scenario + 1 assignment | Har lesson ke baad |
| **Per Module** | Module quiz + mini lab | Har module ke end par |
| **Level-End Checkpoint** | Bada mixed test (saare modules us level ke) | 4 total (Level 1-4 ke end) |
| **Final Capstone** | Module 20 — full real-world project | Course ke end mein 1 |

### 2.1 Per-Lesson Pack (detail)
Har lesson ke baad yeh pack milta hai (answer keys alag file mein):
- **5 MCQ** — concept check (sahi/galat choice).
- **3 Command Exercises** — diye gaye task ke liye exact Git command likho/chalao.
- **2 Debugging Questions** — ek error ya galat output diya jaata, aapko cause + fix batana.
- **1 Real-World Scenario** — "team mein aisa hua, aap kya karoge?" type.
- **1 Practical Assignment** — `student-portfolio` project par haath se karna.

### 2.2 Per-Module
- **Quiz** — us module ke saare lessons se mixed questions.
- **Mini Lab** — ek chhota practical task jo poore module ko jodta hai.

### 2.3 Level-End Checkpoints (4)
Har level (1-4) ke end par ek checkpoint — us level ke saare modules ko cover karta hai. Format: MCQ + command + debugging + scenario, sab milाकर. (Level 5 ka assessment Capstone hi hai.)

### 2.4 Final Capstone (Module 20)
Ek poora real-world project jisme 4-developer team workflow simulate hota hai: branching, PRs, merge/rebase, conflict resolution, CI, signed commits — sab ek saath. Yeh course ka sabse bada aur sabse weighted assessment hai.

---

## 3. Grading Weights

Final grade in 4 cheezon se banta hai:

| Component | Weight |
|-----------|--------|
| Lesson assessments (MCQ + exercises + debugging + scenario + assignment) | **20%** |
| Module quizzes | **20%** |
| Level-end checkpoints (4) | **25%** |
| Final capstone (Module 20) | **35%** |
| **Total** | **100%** |

> **Samajhne ki baat:** Capstone sabse zyada (35%) weight rakhta hai kyunki woh sab kuch ek saath test karta hai — real job jaisa. Lekin daily lessons + quizzes (40% combined) ki consistency bhi utni hi zaroori hai; inko halka mat lo.

### 3.1 Grade Bands (suggested)
| Score | Grade | Matlab |
|-------|-------|--------|
| 90-100% | A | Industry-ready, strong |
| 75-89% | B | Achhi samajh, thoda polish |
| 60-74% | C | Basics clear, practice chahiye |
| < 60% | Retry | Level dohraao, skip mat karo |

---

## 4. Rules for All Assessments
- Sirf **valid modern Git** commands sahi maane jaayenge (jahan sensible ho `git switch`/`git restore` prefer; purane tareeke bhi acceptable agar sahi ho).
- Risky commands (`reset --hard`, `-D`, force push) ke answers mein **warning + recovery** likhna zaroori — warna marks kat sakte.
- Credentials kabhi real nahi — placeholder (`ghp_xxxx`) hi likho.
- SHAs illustrative maane jaayenge.

---

## 5. Sample Level-End Checkpoint — Level 1 (Git Fundamentals)

> **Level 1 covers:** M1 Version Control · M2 Terminal · M3 Installation/Config · M4 First Repository.
> **Time:** ~45 min · **Total:** 20 marks · **Passing:** 12/20.

### Section A — MCQ (5 × 1 = 5 marks)

**Q1.** Version control system ka main faida kya hai?
- a) Code tezi se chalta hai
- b) Har change ka record + wapas jaane ki suvidha
- c) Internet speed badhti hai
- d) Code apne-aap likhta hai

**Q2.** Ek naye khaali repository banane ki command?
- a) `git start`
- b) `git new`
- c) `git init`
- d) `git create`

**Q3.** Apna naam Git mein globally set karne ki sahi command?
- a) `git config --global user.name "Asha"`
- b) `git set name "Asha"`
- c) `git user.name "Asha"`
- d) `git name --global "Asha"`

**Q4.** `git status` kya dikhata hai?
- a) Internet speed
- b) Working directory aur staging ki current state
- c) Sirf last commit ka message
- d) Remote server ka IP

**Q5.** Terminal mein current folder ka path dikhane wali command (Linux/macOS)?
- a) `cd`
- b) `ls`
- c) `pwd`
- d) `path`

---

### Section B — Command Exercises (3 × 2 = 6 marks)
Exact command(s) likho.

**Q6.** `student-portfolio` naam ka folder banao aur usmein ek naya Git repository initialize karo.

**Q7.** Apni email `asha@example.com` globally configure karo aur phir verify karne ke liye poori config list dekho.

**Q8.** Default branch ka naam `main` set karo (naye repos ke liye), globally.

---

### Section C — Debugging (2 × 2 = 4 marks)

**Q9.** Student ne `git status` chalaya aur yeh aaya:
```
fatal: not a git repository (or any of the parent directories): .git
```
Cause + fix batao.

**Q10.** Student ne commit karne ki koshish ki par yeh aaya:
```
On branch main
nothing to commit, working tree clean
```
Kya yeh error hai? Possible reasons + agla step batao.

---

### Section D — Scenario (1 × 5 = 5 marks)

**Q11.** Aapko ek bilkul naye laptop par Git set karna hai aur ek naya project `student-portfolio` shuru karna hai jisme pehla commit bhi ho. Step-by-step batao kya-kya karoge (config se le kar first commit tak), aur har step kyun zaroori hai. (Illustrative output ki zaroorat nahi, sirf commands + reason.)

---

## 6. Answer Key — Level 1 Sample Checkpoint

### Section A — MCQ
| Q | Answer | Explanation |
|---|--------|-------------|
| Q1 | **b** | VCS har change track karta hai aur purani state par wapas jaane deta hai. |
| Q2 | **c** | `git init` ek naya khaali `.git` repo banata hai. Baaki commands exist hi nahi karti. |
| Q3 | **a** | `git config --global user.name "..."` sahi syntax hai. |
| Q4 | **b** | `git status` working dir + staging ki state batata hai. |
| Q5 | **c** | `pwd` = print working directory. |

### Section B — Command Exercises

**Q6.**
```bash
mkdir student-portfolio
cd student-portfolio
git init
```
Expected output:
```
Initialized empty Git repository in /.../student-portfolio/.git/
```

**Q7.**
```bash
git config --global user.email "asha@example.com"
git config --global --list
```
Expected (partial, illustrative):
```
user.name=Asha
user.email=asha@example.com
init.defaultbranch=main
```

**Q8.**
```bash
git config --global init.defaultBranch main
```
(No output — set ho jaata hai. Verify: `git config --global init.defaultBranch` → `main`.)

### Section C — Debugging

**Q9.**
- **Cause:** Aap us folder mein ho jo Git repo nahi hai (koi `.git` nahi), ya `git init`/`clone` kiya hi nahi, ya galat folder mein ho.
- **Fix:** Agar naya project → `git init`. Agar existing → `git clone <url>` ya sahi folder mein `cd` karo. Pehle `pwd` + `ls -a` se confirm karo.

**Q10.**
- Yeh **error nahi**, ek info message hai — working tree aur last commit same hain, commit karne ko kuch naya nahi.
- **Reasons:** sab pehle hi commit ho gaya; editor mein file save nahi hui; file `.gitignore` mein hai; galat branch/folder.
- **Agla step:** `git status` + `git diff` dekho; file save karo; `git check-ignore -v <file>` se ignore check karo.

### Section D — Scenario

**Q11.** Model answer (step-by-step):
```bash
# 1. Identity set karo (har commit par naam/email lagta hai)
git config --global user.name "Asha"
git config --global user.email "asha@example.com"

# 2. Default branch main karo (modern standard)
git config --global init.defaultBranch main

# 3. Project folder banao + usmein jao
mkdir student-portfolio && cd student-portfolio

# 4. Repo initialize karo (.git banega, tracking shuru)
git init

# 5. Ek file banao (taaki commit karne ko content ho)
echo "# Student Portfolio" > README.md

# 6. Stage karo (snapshot ke liye select)
git add README.md

# 7. Pehla commit (local history mein permanent save)
git commit -m "Initial commit: add README"

# 8. Verify
git log --oneline
```
**Kyun (reasons):**
- Config isliye taaki har commit par sahi author lage.
- `init.defaultBranch main` modern naming ke liye.
- `init` se Git tracking start.
- `add` → staging, phir `commit` → permanent snapshot with message.
- `git log` se confirm ki commit ban gaya.

**Marking guide (5 marks):** config (1) · init in sahi folder (1) · file create + add (1) · commit with message (1) · har step ka sahi reason (1).

---

> **Student ko salaah:** Checkpoint retry allowed hai — 60% se kam aaye to level dohraao. Git seekhna "ratta" nahi, **haath se karke** samajhne wali cheez hai. Har assignment `student-portfolio` par khud chalao.
