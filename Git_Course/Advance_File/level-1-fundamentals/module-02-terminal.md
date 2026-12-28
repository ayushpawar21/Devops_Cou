# Module 2 — Terminal Fundamentals

> **Level 1 — Git Fundamentals** · Terminal basics (ab practical shuru!)
> Language: **Simple Hinglish**
> Sample Project: **`student-portfolio`**

---

## 🎯 Is Module ke baad aap jaanenge

- **Terminal** kya hai aur developers ise kyun use karte hain
- 7 zaroori commands: **`pwd`, `ls`, `cd`, `mkdir`, `touch`, `cat`, `clear`**
- Har command ka **Purpose, Syntax, Arguments, Example, realistic Output, Windows equivalent, exercise**
- Terminal se apna **`student-portfolio` folder** banana (yeh poore course mein chalega)

> Git command-line par sabse behtar chalta hai. Isliye Git seekhne se **pehle** thoda terminal aana zaroori hai. Ghabrao mat — sirf 7 simple commands se kaam chal jaayega. 💪

---

## 0. Terminal kya hai? (Pehle yeh samjho)

**Terminal** (ya **Command Line**, **CLI**, **shell**) ek text-based program hai jahan aap **computer ko commands likhkar** kaam karvate ho — mouse se click karne ki jagah.

- Jo kaam aap mouse se karte ho (folder banana, kholna, file banana) — wahi kaam terminal mein **type** karke hota hai
- Developers terminal pasand karte hain kyunki yeh **fast, precise aur automate-able** hai
- Git bhi terminal se hi sabse achha chalta hai

### Kaunsa terminal kis OS par?

| OS | Terminal ka naam |
|----|------------------|
| **Windows** | **Git Bash** (recommended — Module 3 mein install hoga), ya PowerShell / Command Prompt (CMD) |
| **macOS** | **Terminal** app (built-in), ya iTerm2 |
| **Linux** | **Terminal** (built-in), e.g. GNOME Terminal |

> **Important (beginners ke liye):** Is course mein hum **Git Bash** style commands use karenge (Windows par bhi), kyunki yeh macOS/Linux jaise hi hain — ek hi cheez sab jagah. Lekin har command ka **Windows CMD/PowerShell equivalent** bhi neeche diya hai, taaki aap kisi bhi terminal par kaam kar sako.

### Prompt ko samjho:

Jab terminal kholte ho, aapko kuch aisa dikhta hai:

```
student@laptop:~$
```

- `student` → aapka username
- `laptop` → computer ka naam
- `~` → current folder (`~` ka matlab aapka "home" folder)
- `$` → yahan aap command type karoge (Windows CMD mein yeh `>` hota hai)

> **Note:** Prompt har computer par thoda alag dikhta hai. Jab main output dikhaaunga, to main prompt ko short `$` ke roop mein likhunga. Aapka exact username/path alag hoga — woh **normal** hai.

---

# 📂 Ab 7 Commands — ek-ek karke

---

## 1️⃣ `pwd` — Print Working Directory

**Purpose:** Batata hai ki aap abhi **kaunse folder ke andar** ho (aapka current location). Terminal mein aap kisi ek folder ke "andar" hote ho, aur `pwd` woh full path dikhata hai.

**Syntax:**
```bash
pwd
```

**Arguments:** Koi argument nahi lagta. Bस `pwd` likhkar Enter.

**Example:**
```bash
$ pwd
```

**Realistic Output (macOS/Linux):**
```
/Users/student
```
*(illustrative — aapka path aapke username par depend karega)*

**Realistic Output (Git Bash on Windows):**
```
/c/Users/student
```

**Kab use karein:** Jab confuse ho jao ki "main abhi kahan hoon?" — `pwd` chala ke dekh lo. Bahut useful jab Git repo ke andar/bahar ka pata lagana ho.

### 🪟 Windows Equivalent

| Terminal | Command |
|----------|---------|
| Git Bash / macOS / Linux | `pwd` |
| Windows CMD | `cd` (bina argument ke) |
| Windows PowerShell | `pwd` (chalta hai) ya `Get-Location` |

**Practical Exercise:** Apna terminal kholo aur `pwd` chalao. Note karo aap abhi kaunse folder mein ho.

---

## 2️⃣ `ls` — List

**Purpose:** Current folder ke andar jo bhi **files aur folders** hain, unki list dikhata hai. (`ls` = "list".)

**Syntax:**
```bash
ls [options] [path]
```

**Arguments / Options:**
- (kuch nahi) → current folder ki list
- `-l` → **long** format (details: permissions, size, date)
- `-a` → **all**, chhipi hui (hidden) files bhi jinka naam `.` se shuru hota hai (jaise `.git`, `.gitignore`)
- `-la` ya `-al` → dono ek saath
- `ls <folder-name>` → kisi aur folder ki list

**Example:**
```bash
$ ls
```

**Realistic Output:**
```
Desktop    Documents    Downloads    Music    Pictures
```
*(illustrative — aapke folder ke hisaab se alag hoga)*

**Example with `-la`:**
```bash
$ ls -la
```

**Realistic Output:**
```
total 24
drwxr-xr-x  5 student staff  160 Dec 29 10:12 .
drwxr-xr-x  3 student staff   96 Dec 29 09:40 ..
drwxr-xr-x  4 student staff  128 Dec 29 10:10 Documents
-rw-r--r--  1 student staff   84 Dec 29 10:11 notes.txt
```
*(illustrative output)*
- `.` → current folder, `..` → parent (upar wala) folder
- `d` se shuru = **directory** (folder); `-` se shuru = **file**

### 🪟 Windows Equivalent

| Terminal | Command |
|----------|---------|
| Git Bash / macOS / Linux | `ls`, `ls -la` |
| Windows CMD | `dir` |
| Windows PowerShell | `dir` ya `ls` (alias) ya `Get-ChildItem` |

**Practical Exercise:** `ls` chalao. Phir `ls -la` chalao aur dekho hidden files (jo `.` se shuru hoti hain) ab dikh rahi hain.

---

## 3️⃣ `cd` — Change Directory

**Purpose:** Ek folder se doosre folder mein **jaana** (move karna). "Folder ke andar jao" ya "bahar aao".

**Syntax:**
```bash
cd <folder-name>
```

**Arguments:**
- `cd <folder-name>` → us folder ke **andar** jao
- `cd ..` → ek level **upar** (parent folder) jao
- `cd ../..` → do level upar
- `cd ~` ya sirf `cd` → **home** folder par jao
- `cd /full/path` → kisi bhi exact path par jao
- `cd -` → pichhle folder par wapas (jahan abhi-abhi the)

**Example:**
```bash
$ pwd
/Users/student
$ cd Documents
$ pwd
/Users/student/Documents
```

**Expected Output:** `cd` successful ho to **koi output nahi** aata — bस prompt badal jaata hai aur agla `pwd` naya location dikhata hai. (Yeh normal hai — "no output = success".)

**Agar folder exist na kare:**
```bash
$ cd Documnts
```
```
bash: cd: Documnts: No such file or directory
```
*(spelling galat thi — error normal hai)*

### 💡 Tip — TAB key auto-complete

Folder ka naam poora type mat karo. Pehle 2-3 letters likho, phir **Tab** dabao — terminal naam khud poora kar dega. Fast + typo avoid.

### 🪟 Windows Equivalent

| Terminal | Command |
|----------|---------|
| Git Bash / macOS / Linux | `cd Documents`, `cd ..` |
| Windows CMD | `cd Documents` (same!), upar jaane ko `cd ..` |
| Windows PowerShell | `cd Documents` (same) |

> **Note:** `cd` har OS par kaafi similar hai. CMD mein drive badalne ke liye `D:` type karna padta hai (jaise `D:` fir `cd folder`).

**Practical Exercise:** `cd Documents` se andar jao, `pwd` se confirm karo, phir `cd ..` se wapas bahar aao.

---

## 4️⃣ `mkdir` — Make Directory

**Purpose:** Ek **naya folder (directory)** banata hai. (`mkdir` = "make directory".)

**Syntax:**
```bash
mkdir <folder-name>
```

**Arguments:**
- `mkdir myfolder` → "myfolder" naam ka folder banao
- `mkdir folder1 folder2 folder3` → ek saath kई folders
- `mkdir -p a/b/c` → nested folders (`a` ke andar `b`, uske andar `c`) ek hi baar mein

**Example:**
```bash
$ mkdir practice
$ ls
```

**Realistic Output:**
```
practice
```
*(folder ban gaya, `ls` mein dikh raha hai; `mkdir` khud koi output nahi deta — no output = success)*

**Agar folder pehle se ho:**
```bash
$ mkdir practice
mkdir: practice: File exists
```
*(same naam ka folder pehle se hai)*

### 🪟 Windows Equivalent

| Terminal | Command |
|----------|---------|
| Git Bash / macOS / Linux | `mkdir practice` |
| Windows CMD | `md practice` ya `mkdir practice` |
| Windows PowerShell | `mkdir practice` ya `New-Item -ItemType Directory practice` |

**Practical Exercise:** `mkdir test-folder` banao, `ls` se confirm karo, phir `cd test-folder` se andar jao.

---

## 5️⃣ `touch` — File banana (empty)

**Purpose:** Ek **nayi, khaali (empty) file** banata hai. (Originally `touch` file ka timestamp update karta hai, par beginners ke liye iska main use "nayi file banana" hai.)

**Syntax:**
```bash
touch <file-name>
```

**Arguments:**
- `touch index.html` → "index.html" naam ki empty file banao
- `touch a.txt b.txt c.txt` → ek saath kई files

**Example:**
```bash
$ touch index.html
$ ls
```

**Realistic Output:**
```
index.html
```
*(file ban gayi; `touch` khud koi output nahi deta — no output = success)*

### 🪟 Windows Equivalent

| Terminal | Command |
|----------|---------|
| Git Bash / macOS / Linux | `touch index.html` |
| Windows CMD | `type nul > index.html` |
| Windows PowerShell | `New-Item index.html` ya `ni index.html` |

> **Note:** Windows CMD mein `touch` command by default nahi hota. **Git Bash** install karne ke baad (Module 3) Windows par bhi `touch` chal jaata hai — isi liye hum Git Bash recommend karte hain!

**Practical Exercise:** `touch notes.txt` banao, `ls` se confirm karo.

---

## 6️⃣ `cat` — File ka content dekhna

**Purpose:** Kisi file ke andar ka **content terminal par dikhata** hai (file ko kholne ki zaroorat nahi). (`cat` = "concatenate".)

**Syntax:**
```bash
cat <file-name>
```

**Arguments:**
- `cat notes.txt` → file ka pura content print karo
- `cat a.txt b.txt` → do files ka content ek saath jod kar dikhao

**Example (pehle file mein kuch likhte hain):**
```bash
$ echo "My name is Riya" > about.txt
$ cat about.txt
```

**Realistic Output:**
```
My name is Riya
```
*(illustrative content)*

**Agar file khaali ho:**
```bash
$ cat empty.txt
```
*(kuch nahi dikhega — file khaali hai, yeh normal hai)*

**Agar file exist na kare:**
```bash
$ cat missing.txt
cat: missing.txt: No such file or directory
```

### 🪟 Windows Equivalent

| Terminal | Command |
|----------|---------|
| Git Bash / macOS / Linux | `cat notes.txt` |
| Windows CMD | `type notes.txt` |
| Windows PowerShell | `cat notes.txt` (alias) ya `Get-Content notes.txt` |

**Practical Exercise:** `about.txt` mein apna naam likho (`echo "Your Name" > about.txt`), phir `cat about.txt` se content dekho.

---

## 7️⃣ `clear` — Screen saaf karna

**Purpose:** Terminal screen ko **saaf (clean)** kar deta hai. Purani commands/output upar chale jaate hain, ek fresh clean screen milti hai. (Kuch delete nahi hota — sirf display saaf hoti hai.)

**Syntax:**
```bash
clear
```

**Arguments:** Koi nahi. Bस `clear` + Enter.

**Example:**
```bash
$ clear
```

**Expected Output:** Screen clean ho jaati hai, prompt sabse upar aa jaata hai. (Koi text output nahi.)

### 💡 Tip — Shortcut
`clear` type karne ke bajaye **`Ctrl + L`** bhi daba sakte ho — same kaam, aur fast.

### 🪟 Windows Equivalent

| Terminal | Command |
|----------|---------|
| Git Bash / macOS / Linux | `clear` ya `Ctrl + L` |
| Windows CMD | `cls` |
| Windows PowerShell | `clear` ya `cls` |

**Practical Exercise:** Kuch commands chalao (jaise `ls`, `pwd`), screen bhar jaane do, phir `clear` chala ke screen saaf karo.

---

## 📊 Saari Commands — One-Glance Table

| Command | Kaam | Windows (CMD) | PowerShell |
|---------|------|---------------|------------|
| `pwd` | Current folder dikhao | `cd` (akela) | `pwd` / `Get-Location` |
| `ls` | Files/folders list | `dir` | `dir` / `Get-ChildItem` |
| `cd` | Folder change karo | `cd` | `cd` |
| `mkdir` | Naya folder banao | `md` / `mkdir` | `mkdir` / `New-Item -ItemType Directory` |
| `touch` | Nayi khaali file | `type nul > file` | `New-Item file` |
| `cat` | File content dikhao | `type file` | `cat` / `Get-Content` |
| `clear` | Screen saaf karo | `cls` | `clear` / `cls` |

---

## 🚀 Mini Project — `student-portfolio` folder banao (IMPORTANT)

Yeh folder **poore course mein** chalega. Chalo isko terminal se banate hain — jo abhi seekha woh sab use hoga.

> **Pehle decide karo folder kahan banega.** Hum ise home folder ke andar banayenge. Aap chaaho to Desktop par bhi bana sakte ho — bस `cd` se wahan pahunch jao pehle.

**Step-by-step (Git Bash / macOS / Linux):**

```bash
$ pwd
/Users/student

$ mkdir student-portfolio

$ ls
Desktop    Documents    Downloads    student-portfolio

$ cd student-portfolio

$ pwd
/Users/student/student-portfolio

$ ls -la
total 0
drwxr-xr-x  2 student staff   64 Dec 29 10:30 .
drwxr-xr-x  8 student staff  256 Dec 29 10:30 ..
```
*(illustrative output — folder abhi khaali hai, sirf `.` aur `..` dikh rahe hain. Yeh bilkul sahi hai!)*

**Kya hua, step-by-step:**
1. `pwd` → dekha hum kahan hain
2. `mkdir student-portfolio` → folder bana diya
3. `ls` → confirm kiya folder ban gaya
4. `cd student-portfolio` → folder ke andar aa gaye
5. `pwd` → confirm kiya ab hum folder ke andar hain
6. `ls -la` → dekha folder khaali hai (sirf `.` aur `..`)

> ✅ **Module 2 ka target poora:** `student-portfolio` ek **khaali folder** ban gaya hai. **Abhi ismein koi file ya Git nahi hai** — woh Module 3 (Git install/configure) aur Module 4 (`git init` + pehli file) mein aayega. Abhi ke liye bस khaali folder kaafi hai. 🎉

### 🪟 Wahi cheez Windows CMD par:

```cmd
C:\Users\student> md student-portfolio
C:\Users\student> dir
C:\Users\student> cd student-portfolio
C:\Users\student\student-portfolio>
```

---

## 🧠 Quick Recap

- **Terminal** = commands likh ke computer se kaam karvana (mouse ki jagah)
- `pwd` = main kahan hoon · `ls` = yahan kya hai · `cd` = folder badlo
- `mkdir` = folder banao · `touch` = file banao · `cat` = file padho · `clear` = screen saaf
- **Git Bash** Windows par bhi macOS/Linux jaise commands deta hai
- **"No output = success"** — mkdir/touch/cd safal ho to kuch nahi dikhta, yeh normal hai
- Humne `student-portfolio` khaali folder bana liya ✅

**Aage kya?** Module 3 mein **Git install** karenge, **Git Bash** (Windows), aur apni **Git identity configure** karenge. 👇

---

# 📝 Practice Pack — Module 2

> Terminal kholo aur sach mein chalao — padhne se nahi, karne se aata hai!

## Part A — 5 MCQs

**Q1.** Aap bhool gaye ki abhi kaunse folder mein ho. Kaunsi command chalaoge?
- a) `ls`
- b) `pwd`
- c) `cd`
- d) `cat`

**Q2.** Current folder ki saari files (hidden `.git` jaisi bhi) dekhni hain. Kaunsi command?
- a) `ls`
- b) `ls -l`
- c) `ls -la`
- d) `dir only`

**Q3.** Windows CMD mein naya folder banane ki command kya hai?
- a) `touch`
- b) `md` (ya `mkdir`)
- c) `new folder`
- d) `cat`

**Q4.** Aapne `mkdir photos` chalaya aur koi output nahi aaya. Iska matlab?
- a) Error aaya, folder nahi bana
- b) Command safal rahi (no output = success); `ls` se confirm karo
- c) Terminal hang ho gaya
- d) Folder read-only ban gaya

**Q5.** Linux/Git Bash mein `clear` command kya karti hai?
- a) Saari files delete kar deti hai
- b) Current folder delete kar deti hai
- c) Sirf terminal screen saaf karti hai (data safe rehta hai)
- d) Git history mita deti hai

---

## Part B — 3 Command-Based Exercises

**C1.** Niche steps follow karke commands likho (terminal mein chalao bhi):
1. Home folder par jao
2. `coding-practice` naam ka folder banao
3. Us folder ke andar jao
4. Confirm karo ki aap ab usi folder mein ho

**C2.** `coding-practice` folder ke andar: ek file `hello.txt` banao, usme likho `Hello Git`, phir uska content terminal par dikhao. (Commands likho.)

**C3.** Ek hi line/sequence mein batao: current folder mein kaun-kaunsi files hain (hidden samet) kaise dekhoge, aur phir screen kaise saaf karoge.

---

## Part C — 2 Debugging Questions 🐛

**D1.** Student `cd documents` likhta hai aur yeh error aata hai:
```
bash: cd: documents: No such file or directory
```
...jabki `ls` mein `Documents` folder saaf dikh raha hai. Problem kya hai aur fix kya?

**D2.** Windows CMD par student ne `touch notes.txt` likha aur error aaya `'touch' is not recognized...`. Kyun? Aur Windows par empty file banane ke 2 sahi tareeke batao.

---

## Part D — 1 Real-World Scenario 🌍

**S1.** Aapko apne naye project ke liye yeh structure terminal se banana hai (bina mouse use kiye):
```
myweb/
 ├── index.html
 ├── style.css
 └── about.txt
```
Shuru se end tak ki saari commands sequence mein likho (folder banane se le kar teeno files banane tak), aur phir confirm karne ki command bhi.

---

## Part E — 1 Assignment 📄

**A1.** Apna **`student-portfolio`** folder (jo module mein banaya) ko terminal se recreate/verify karo:
1. `student-portfolio` folder banao (agar nahi hai)
2. Uske andar jao
3. `pwd` se full path note karo
4. `ls -la` chala ke confirm karo folder khaali hai
5. Ek screenshot ya apni copy mein saari commands + output likh ke rakho

Yeh folder Module 3-4 mein use hoga, isliye isse delete mat karna!

---

# ✅ ANSWER KEY — Module 2

## Part A — MCQ Answers

**Q1 → (b)** `pwd` current working directory (aapka location) dikhata hai.

**Q2 → (c)** `ls -la` = long format + all (hidden files samet, jo `.` se shuru hoti hain jaise `.git`).

**Q3 → (b)** Windows CMD mein `md` (ya `mkdir`) folder banata hai. `touch` CMD mein default nahi hota.

**Q4 → (b)** Bahut saari commands (mkdir, touch, cd) safal hone par **koi output nahi** detin. "No output = success." Confirm karne ko `ls` chalao.

**Q5 → (c)** `clear` sirf **screen** saaf karta hai — koi file/folder/history delete nahi hoti, sab data safe.

## Part B — Command Answers

**C1:**
```bash
cd ~                 # (ya sirf: cd)
mkdir coding-practice
cd coding-practice
pwd                  # confirm — path ke end mein coding-practice dikhega
```

**C2:**
```bash
touch hello.txt
echo "Hello Git" > hello.txt
cat hello.txt
# Output: Hello Git
```

**C3:**
```bash
ls -la      # hidden samet sab files
clear       # (ya Ctrl + L) screen saaf
```

## Part C — Debugging Answers

**D1:** Terminal **case-sensitive** hai (khaas kar Linux/macOS/Git Bash). Folder ka naam `Documents` hai (capital D) par student ne `documents` (small d) likha. **Fix:** `cd Documents` (sahi capitalization), ya `cd Doc` + **Tab** se auto-complete.

**D2:** Windows CMD mein `touch` by default available nahi hota (yeh Unix command hai). Sahi tareeke:
1. CMD: `type nul > notes.txt`
2. PowerShell: `New-Item notes.txt` (ya `ni notes.txt`)
3. (Bonus) **Git Bash** install karne ke baad Windows par bhi `touch notes.txt` chal jaata hai.

## Part D — Scenario Answer

**S1 (sample):**
```bash
mkdir myweb
cd myweb
touch index.html style.css about.txt
ls -la
```
*(`touch` ek line mein teeno files bana deta hai. `ls -la` se confirm.)*
Ya alag-alag:
```bash
mkdir myweb
cd myweb
touch index.html
touch style.css
touch about.txt
ls
```

## Part E — Assignment Check

**A1 checklist:**
- ✅ `student-portfolio` folder exist karta hai
- ✅ Aap uske andar ja sakte ho (`cd`)
- ✅ `pwd` full path dikhata hai (e.g. `/Users/you/student-portfolio`)
- ✅ `ls -la` dikhata hai folder khaali hai (sirf `.` aur `..`)
Sab ho gaya? Great — ab Module 3 mein Git set karte hain! 🎉

---

> **Next:** [Module 3 — Git Installation & Configuration](./module-03-git-installation.md) — Git install karenge aur apni identity configure karenge.
