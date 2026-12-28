# Module 3 — Git Installation & Configuration

> **Level 1 — Git Fundamentals** · Git install + identity setup
> Language: **Simple Hinglish**
> Sample Project: **`student-portfolio`**

---

## 🎯 Is Module ke baad aap jaanenge

- Git ko **Windows, Linux, macOS** par install karna
- **Git Bash** (Windows ka best terminal) kya hai
- **VS Code** ke saath Git integration
- Yeh 5 commands — **full 20-step framework** ke saath:
  - `git --version`
  - `git config --global user.name`
  - `git config --global user.email`
  - `git config --list`
  - `git config --global init.defaultBranch main`

> **Continuity:** Module 2 mein humne khaali `student-portfolio` folder banaya. Ab Git install karke apni **identity configure** karenge — taaki Module 4 mein pehla commit karte waqt Git ko pata ho "yeh kisne kiya".

---

# 🛠️ Part 1 — Git Installation

## Windows par Git install karna

Windows par Git ke saath ek bonus milta hai: **Git Bash** — ek terminal jo Linux/macOS jaisi commands (jo humne Module 2 mein seekhin) chalata hai.

**Steps:**
1. Browser mein jao: **https://git-scm.com/download/win**
2. Download apne aap shuru ho jaayega (64-bit installer `.exe`)
3. Installer chalao (double-click). Zyadatar screens par **default options theek hain** — "Next" dabate jao
4. Ek important screen aayegi — **"Adjusting your PATH environment"** → default option *"Git from the command line and also from 3rd-party software"* chuno
5. Default editor: beginners `Nano` ya `VS Code` choose kar sakte hain (default Vim thoda mushkil hai)
6. Install hone do → **Finish**
7. Ab **Git Bash** app search karo (Start menu mein) aur kholo

> **Git Bash kya hai?** Windows ka ek terminal jisme `ls`, `touch`, `cat`, `pwd` jaisi Unix commands chalti hain — bilkul Linux/macOS jaisi. Isi liye hum poore course mein **Git Bash recommend karte hain** (CMD/PowerShell ke bajaye).

---

## Linux par Git install karna

Linux par Git aksar pehle se hota hai. Nahi hai to package manager se:

**Ubuntu / Debian (apt):**
```bash
sudo apt update
sudo apt install git
```

**Fedora / RHEL / CentOS (dnf):**
```bash
sudo dnf install git
```

> `sudo` ka matlab "admin ki permission se" — password maang sakta hai. Yeh normal hai.

---

## macOS par Git install karna

**Tareeka 1 — Homebrew (recommended, agar `brew` installed hai):**
```bash
brew install git
```

**Tareeka 2 — Xcode Command Line Tools:**
```bash
xcode-select --install
```
Yeh ek popup kholega; **Install** dabao. Isme Git aa jaata hai.

> **Note:** macOS mein aksar ek purana Git pehle se hota hai. Latest version ke liye Homebrew se install karna best hai.

---

## 🧩 Part 2 — VS Code Integration

**VS Code** (free code editor) Git ke saath bahut achha kaam karta hai.

1. **VS Code download:** https://code.visualstudio.com
2. Install karke kholo
3. Left sidebar mein **Source Control** icon (teen jude hue dots jaisa) — yeh Git ka GUI view hai
4. VS Code ka built-in **Terminal** kholo: menu *Terminal → New Terminal* (ya shortcut `` Ctrl + ` ``)
5. Windows par VS Code terminal ko **Git Bash** par set karo: terminal dropdown (`v`) → *Select Default Profile* → **Git Bash**

> VS Code khud Git ko detect kar leta hai jab woh system par installed ho. Changes, staged files, branches — sab visually dikhte hain. Par is course mein hum **command-line** se seekhenge taaki andar ki samajh bane; VS Code sirf dekhne/edit karne ke liye.

---

## ✅ Install hua ya nahi? — Verify

Koi bhi terminal (Git Bash / Terminal) kholo aur chalao:
```bash
git --version
```
Agar version number aaya (jaise `git version 2.43.0`), to **Git install ho gaya!** 🎉 (Yeh hamari pehli command bhi hai — ab detail mein 👇)

---

# 📘 Part 3 — Commands (Full 20-Step Framework)

> Har command neeche is course ke **output-format block** ko follow karti hai.

---

## COMMAND 1 — `git --version`

```
COMMAND:            git --version

PURPOSE:            Batata hai ki aapke computer par Git ka kaunsa version
                    installed hai. Yeh confirm karne ka pehla tareeka hai ki
                    Git theek se install hua ya nahi.

WHY:                Git use karne se pehle verify karna zaroori hai ki woh
                    installed hai. Saath hi, kuch features sirf naye versions
                    mein hote hain (jaise `git switch`, `git restore`), isliye
                    version jaanna useful hai.

REAL-LIFE ANALOGY:  Jaise nayi car chalane se pehle check karte ho ki engine
                    start ho raha hai ya nahi — waise hi Git use karne se pehle
                    yeh check ki "Git zinda hai?".

SYNTAX:             git --version

SYNTAX BREAKDOWN:   git        → Git program ko bulaya
                    --version  → ek "flag/option" jo version number maangta hai
                    (double dash -- long options ke liye hota hai)

PREREQUISITES:      - Git install hona chahiye (Part 1)
                    - Ek terminal khula hona chahiye

BEFORE STATE:       Terminal khula hai, hum kisi bhi folder mein ho sakte hain
                    (is command ke liye folder matter nahi karta).

PRACTICAL DEMO:     $ git --version

EXPECTED OUTPUT:    git version 2.43.0
                    (illustrative — aapka number alag/naya ho sakta hai, jaise
                     2.39.x macOS par, ya 2.4x Windows/Linux par. Koi exact
                     number zaroori nahi — bस number aa jaaye to kaafi.)

                    Agar Git install NAHI hai to aisa kuch aayega:
                    bash: git: command not found              (Linux/macOS/Git Bash)
                    'git' is not recognized as an internal...  (Windows CMD)

AFTER STATE:        Kuch change nahi hota — yeh ek "read-only" command hai jo
                    sirf information deti hai. Koi file/folder modify nahi hoti.

INTERNAL WORKING:   Terminal apne PATH mein `git` program dhoondhta hai, use
                    chalata hai `--version` ke saath. Git apni build-time ki
                    version string print karke exit ho jaata hai.

VISUAL FLOW:        [ aap ] --"git --version"--> [ terminal dhoondhta git ]
                             --> [ git version string print ] --> [ done ]

VARIATIONS:         git version        → same output (dash ke bina bhi chalta)
                    git --help         → Git ki general help
                    git <cmd> --version → kaam nahi karta; version sirf git ka

REAL-WORLD USE CASE: Nayi machine/CI server set karte waqt sabse pehle
                    `git --version` chalaya jaata hai — confirm karne ke liye
                    ki Git available hai aur version compatible hai.

COMMON ERRORS:      - "command not found" → Git install nahi hua / PATH mein
                      nahi. Fix: Git install karo (Part 1), terminal dobara kholo.
                    - Bahut purana version → `git switch`/`git restore` na chale.
                      Fix: Git update karo.

BEST PRACTICES:     - Koi bhi Git tutorial follow karne se pehle version check karo
                    - Modern features ke liye reasonably recent version rakho
                    - Install ke baad hamesha ek baar verify karo

PRACTICE:
  Easy:        Apne terminal mein `git --version` chalao aur version note karo.
  Medium:      `git version` (bina dash) aur `git --version` — dono chala ke
               compare karo. Kya output same hai?
  Challenging: `git --help` chala ke dekho yeh kis tarah ki help dikhata hai,
               aur `--version` us list mein kahan fit hota hai samjho.

INTERVIEW QUESTIONS:
  Q1: `git --version` kyun chalate hain?
  A1: Confirm karne ke liye ki Git installed hai aur kaunsa version hai (features
      version par depend karte hain).

  Q2: `git --version` aur `git version` mein kya farak hai?
  A2: Dono same output dete hain — `--version` flag style hai, `version`
      subcommand style; result identical.

  Q3: Kya `git --version` koi file change karta hai?
  A3: Nahi, yeh read-only hai; sirf information print karta hai.

  Scenario: Nayi laptop par Git set-up karke verify karna hai ki sab theek hai.
  Ans: Pehla step — `git --version` chalao. Number aaya to install OK; "command
       not found" aaya to Git install karna padega.
```

---

## COMMAND 2 — `git config --global user.name`

```
COMMAND:            git config --global user.name "Your Name"

PURPOSE:            Git ko batata hai ki commits karne wale ka NAAM kya hai.
                    Yeh naam har commit ke saath permanently record hota hai.

WHY:                Git har commit mein "author" ka naam + email save karta hai
                    taaki pata chale kisne kya kiya. Agar naam set nahi kiya, to
                    pehla commit karte waqt Git warning deta/rok sakta hai.

REAL-LIFE ANALOGY:  Jaise exam copy par upar apna naam likhte ho taaki teacher
                    jaane kiski copy hai — waise hi Git ko aapka naam chahiye
                    taaki har commit par "likhne wale" ka naam lag sake.

SYNTAX:             git config --global user.name "Your Name"

SYNTAX BREAKDOWN:   git config   → Git ki settings (configuration) badalne wala command
                    --global     → yeh setting is computer ke SAARE repos par lagegi
                    user.name    → kaunsi setting (key) — yahan user ka naam
                    "Your Name"  → value (quotes mein, kyunki naam mein space ho sakta)

PREREQUISITES:      - Git installed (git --version se verify)
                    - Terminal khula

BEFORE STATE:       Git abhi aapka naam nahi jaanta. Agar abhi `git config --global
                    user.name` (bina value) chalao to shayद khaali aaye (set hi nahi).

PRACTICAL DEMO:     $ git config --global user.name "Riya Sharma"

                    (apna asli naam daalo — yeh illustrative hai)

EXPECTED OUTPUT:    (koi output nahi)
                    Yeh command safal hone par kuch print NAHI karti.
                    "No output = success." Confirm karne ko value wapas padho:

                    $ git config --global user.name
                    Riya Sharma

AFTER STATE:        Aapka naam global Git config file mein save ho gaya
                    (file: ~/.gitconfig). Ab is computer ke har commit par
                    yeh naam author ke roop mein lagega.

INTERNAL WORKING:   Git aapki home directory mein ek text file ~/.gitconfig kholta
                    (ya banata) hai aur usme likhta hai:
                        [user]
                            name = Riya Sharma
                    Jab aap commit karoge, Git yahan se naam padh kar commit mein
                    daal deta hai.

VISUAL FLOW:        git config --global user.name "Riya Sharma"
                            |
                            v
                    ~/.gitconfig  →  [user] name = Riya Sharma
                            |
                            v
                    har future commit → author: Riya Sharma

VARIATIONS:         --global → saare repos (puri machine) ke liye   ← normal choice
                    --local  → sirf current repo ke liye (us repo ke .git/config mein)
                    --system → poore system/saare users ke liye (admin rights chahiye)
                    (bina level diye padho: git config user.name)

REAL-WORLD USE CASE: Developer nayi machine par pehli baar Git set karte waqt
                    apna naam + email --global set karta hai, taaki har project
                    mein alag-alag set na karna pade. Company laptop par kabhi
                    --local se office naam/email per-repo bhi set karte hain.

COMMON ERRORS:      - Naam quotes ke bina likhna jabki usme space hai:
                      git config --global user.name Riya Sharma  ← galat
                      Git sirf "Riya" le sakta hai. Fix: quotes lagao "Riya Sharma".
                    - --global ki jagah --globel / typo → "error: ... usage".

BEST PRACTICES:     - Apna asli (ya consistent) naam use karo — yeh public commits
                      mein dikhega (GitHub par bhi)
                    - Pehli baar --global set karo taaki baar-baar na karna pade
                    - Space wale naam hamesha quotes mein

PRACTICE:
  Easy:        Apna naam set karo: git config --global user.name "Your Name"
  Medium:      Set karne ke baad confirm karo: git config --global user.name
               (value wapas aani chahiye)
  Challenging: --global aur --local ka farak samjho: ek test repo mein --local
               se alag naam set karke dekho aur global se compare karo.

INTERVIEW QUESTIONS:
  Q1: user.name kyun set karte hain?
  A1: Taaki har commit mein author ka naam record ho — pata chale kisne commit kiya.

  Q2: --global aur --local mein farak?
  A2: --global poori machine ke saare repos par lagta hai; --local sirf current
      repo par (woh global ko override kar deta hai us repo ke liye).

  Q3: Kya naam set karna commit se pehle zaroori hai?
  A3: Haan — warna Git pehle commit par warning/error de sakta hai ki identity
      unknown hai.

  Scenario: Company ne bola office projects par office naam use karo, personal par
            personal. Kaise?
  Ans: --global se personal naam set karo (default), aur office repos ke andar
       --local se office naam set karo — local global ko override kar deta hai.
```

---

## COMMAND 3 — `git config --global user.email`

```
COMMAND:            git config --global user.email "you@example.com"

PURPOSE:            Git ko aapka EMAIL batata hai. Naam ki tarah, email bhi har
                    commit ke saath record hota hai aur author ko identify karta hai.

WHY:                GitHub jaise platforms commits ko aapke account se "email" ke
                    zariye match karte hain. Sahi email set na ho to GitHub par
                    aapke commits aapke profile se link nahi honge (green squares
                    nahi dikhenge!).

REAL-LIFE ANALOGY:  Email ek "unique ID card" jaisa hai. Do logon ka naam same ho
                    sakta hai, par email unique hota hai — isi se GitHub pehchaanta
                    hai ki commit asli mein kiska hai.

SYNTAX:             git config --global user.email "you@example.com"

SYNTAX BREAKDOWN:   git config         → settings badalne wala command
                    --global           → saari machine ke repos par lagega
                    user.email         → setting ki key — user ka email
                    "you@example.com"  → value (aapka email)

PREREQUISITES:      - Git installed
                    - Aapke paas ek email ho (aage GitHub account bhi isi se banega)

BEFORE STATE:       Git aapka email nahi jaanta. user.name shayad set ho (Command 2),
                    par email abhi khaali.

PRACTICAL DEMO:     $ git config --global user.email "riya@example.com"

                    (apna asli email daalo. Yahan example.com sirf illustrative/
                     safe placeholder hai — real credentials kabhi docs mein nahi.)

EXPECTED OUTPUT:    (koi output nahi) — safal hone par kuch print nahi hota.
                    Confirm karo:

                    $ git config --global user.email
                    riya@example.com

AFTER STATE:        Email ~/.gitconfig mein save ho gaya:
                        [user]
                            name = Riya Sharma
                            email = riya@example.com
                    Ab commits is email se tag honge.

INTERNAL WORKING:   Command 2 ki tarah, Git ~/.gitconfig file ke [user] section
                    mein `email = ...` line likh/update karta hai. Commit ke waqt
                    Git yeh email author field mein daal deta hai.

VISUAL FLOW:        git config --global user.email "riya@example.com"
                            |
                            v
                    ~/.gitconfig → [user] email = riya@example.com
                            |
                            v
                    commit → author email: riya@example.com → GitHub match

VARIATIONS:         --global / --local / --system (Command 2 jaisa hi behavior)
                    GitHub ek "noreply" private email bhi deta hai
                    (jaise 12345+username@users.noreply.github.com) agar aap asli
                    email public commits mein nahi dikhana chahte — privacy ke liye.

REAL-WORLD USE CASE: Developers wahi email set karte hain jo unke GitHub account
                    par hota hai, taaki commits profile se link ho aur contribution
                    graph (green squares) bhare. Privacy chaahiye to GitHub ka
                    noreply email use karte hain.

COMMON ERRORS:      - Galat/typo email → GitHub commit ko profile se link nahi karega
                      (commit to ho jaayega, par "unknown" author dikhega online).
                      Fix: sahi email se dobara set karo (purane commits alag kahani).
                    - Quotes zaroori nahi (email mein space nahi hota) par lagao to
                      bhi theek.

BEST PRACTICES:     - Wahi email use karo jo GitHub account par hoga
                    - Privacy chaahiye to GitHub ka noreply email use karo
                    - Naam aur email dono ek saath set karo (identity complete)
                    - Real email kabhi public tutorial/screenshot mein mat daalo
                      (course mein hum example.com use karte hain — safe practice)

PRACTICE:
  Easy:        Apna email set karo: git config --global user.email "you@example.com"
  Medium:      Confirm karo: git config --global user.email
  Challenging: GitHub ke noreply email concept ko padho aur socho kab aap asli
               email ki jagah use karoge (privacy).

INTERVIEW QUESTIONS:
  Q1: user.email kyun important hai?
  A1: GitHub commits ko email se account se match karta hai; sahi email na ho to
      commits profile se link nahi honge.

  Q2: user.name aur user.email dono zaroori hain?
  A2: Haan — dono mil kar commit ki "identity" banate hain; dono set karna best.

  Q3: GitHub ka noreply email kyun use karte hain?
  A3: Privacy — asli email public commits mein na dikhe, par commits phir bhi
      account se linked rahein.

  Scenario: Student ne commits kiye par GitHub par unke profile par green squares
            nahi dikh rahe. Kyun?
  Ans: Shayad commit email aur GitHub account ka email match nahi karta. Fix:
       `git config --global user.email` ko GitHub wale email par set karo.
```

---

## COMMAND 4 — `git config --list`

```
COMMAND:            git config --list

PURPOSE:            Git ki SAARI current settings (jo abhi effect mein hain) ek
                    list mein dikhata hai — naam, email, aur baaki config.

WHY:                Set karne ke baad verify karna ki sab theek save hua. Ek hi
                    jagah poori configuration ek nazar mein dekhne ke liye.

REAL-LIFE ANALOGY:  Jaise form bharne ke baad "Review your details" page par saari
                    entries ek saath check karte ho — waise hi yeh command aapki
                    saari Git settings ek saath dikhata hai.

SYNTAX:             git config --list

SYNTAX BREAKDOWN:   git config   → settings wala command
                    --list       → "sari settings list karke dikhao" wala flag

PREREQUISITES:      - Git installed
                    - (Behtar) kuch config set kiya ho (Command 2, 3) taaki list
                      mein dikhe

BEFORE STATE:       Humne naam aur email set kiye hain (Command 2 & 3). Ab verify
                    karenge ki woh sach mein save hue.

PRACTICAL DEMO:     $ git config --list

EXPECTED OUTPUT:    user.name=Riya Sharma
                    user.email=riya@example.com
                    init.defaultBranch=main
                    core.editor=code --wait
                    credential.helper=manager
                    (illustrative — aapki list chhoti/badi ho sakti hai; har
                     machine par kuch default lines alag hoti hain. Kam se kam
                     aapka set kiya user.name aur user.email dikhna chahiye.)

AFTER STATE:        Kuch change nahi — yeh read-only command hai, sirf settings
                    dikhata hai.

INTERNAL WORKING:   Git teen jagah se config padhta hai aur merge karke dikhata hai:
                      1. system  (/etc/gitconfig)       — saare users
                      2. global  (~/.gitconfig)         — aapka user
                      3. local   (.git/config)          — current repo (agar repo ke andar ho)
                    Baad wali (local) pehle wali (global/system) ko override karti hai.

VISUAL FLOW:        [system config] + [global config] + [local config]
                            \           |            /
                             \          |           /
                              v         v          v
                          git config --list  (sab merge karke dikhata)

VARIATIONS:         git config --list                → sab (merged)
                    git config --global --list       → sirf global settings
                    git config --local --list        → sirf current repo ki (repo ke andar)
                    git config --list --show-origin   → batata har setting kis FILE se aayi
                    git config user.name              → sirf ek setting ki value

REAL-WORLD USE CASE: Nayi machine set karne ke baad developer `git config --list`
                    se ek baar confirm karta hai ki naam, email, default branch,
                    editor — sab sahi hai. Debugging mein bhi (jab Git ajeeb
                    behave kare) config check karne ka pehla tool.

COMMON ERRORS:      - Repo ke BAHAR `git config --local --list` chalana →
                      "fatal: not in a git directory" (local config sirf repo
                      ke andar hoti hai). Fix: repo ke andar jao ya --global use karo.
                    - List bahut lambi → space dabake scroll karo; `q` se bahar
                      (agar pager mein khula ho).

BEST PRACTICES:     - Naam/email set karne ke BAAD hamesha --list se verify karo
                    - --show-origin use karo jab samajhna ho setting kis file se aa rahi
                    - Regularly check karo ki galat local override to nahi lag gaya

PRACTICE:
  Easy:        git config --list chala ke apna user.name aur user.email dhoondho.
  Medium:      git config --global --list aur git config --list ko compare karo —
               farak samjho.
  Challenging: git config --list --show-origin chala ke dekho kaunsi setting
               kis file (.gitconfig / .git/config) se aa rahi hai.

INTERVIEW QUESTIONS:
  Q1: git config --list kya dikhata hai?
  A1: Saari effective Git settings (system + global + local merged).

  Q2: Settings kitni jagah store hoti hain?
  A2: Teen levels — system, global (user), aur local (repo). Local sabse upar
      priority, phir global, phir system.

  Q3: Kaise pata karein ek setting kis file se aa rahi hai?
  A3: git config --list --show-origin — har line ke saath uski source file dikhata.

  Scenario: Ek repo mein commits galat naam se ho rahe hain jabki global naam sahi.
  Ans: Us repo mein local override hoga. `git config --local --list` se check karo;
       galat user.name local mein set hoga — use theek karo ya unset karo.
```

---

## COMMAND 5 — `git config --global init.defaultBranch main`

```
COMMAND:            git config --global init.defaultBranch main

PURPOSE:            Set karta hai ki jab bhi aap naya repo banao (git init), pehli
                    (default) branch ka naam "main" ho — na ki purana "master".

WHY:                Pehle Git nayi repo ki default branch ka naam "master" rakhta
                    tha. Ab industry standard "main" hai (GitHub, GitLab sab "main"
                    use karte hain). Yeh setting ek baar laga do, phir har naya
                    repo apne aap "main" se shuru hoga — consistency aur modern practice.

REAL-LIFE ANALOGY:  Jaise aap apne naye notebooks ka pehla page hamesha "Index"
                    naam dete ho — ek baar rule bana diya, har naye notebook mein
                    wahi. Yeh setting har naye repo ki pehli branch ka naam fix kar deti.

SYNTAX:             git config --global init.defaultBranch main

SYNTAX BREAKDOWN:   git config              → settings command
                    --global                → poori machine par lagega
                    init.defaultBranch      → setting key: "git init par default branch ka naam"
                    main                    → value (branch ka naam)

PREREQUISITES:      - Git installed (version 2.28+ ismein yeh setting aayi;
                      purane versions ignore kar sakte hain)

BEFORE STATE:       Default branch setting nahi laga — naya `git init` shayad
                    "master" (purane Git) ya "main" (naye Git/GitHub) banata. Hum
                    explicitly "main" fix kar rahe hain.

PRACTICAL DEMO:     $ git config --global init.defaultBranch main

EXPECTED OUTPUT:    (koi output nahi) — safal hone par kuch print nahi hota.
                    Confirm karo:

                    $ git config --global init.defaultBranch
                    main

AFTER STATE:        ~/.gitconfig mein add ho gaya:
                        [init]
                            defaultBranch = main
                    Ab Module 4 mein jab `git init` chalega, branch ka naam "main"
                    hoga. (Yeh Module 4 ke liye perfect setup hai.)

INTERNAL WORKING:   Git ~/.gitconfig ke [init] section mein defaultBranch = main
                    likh deta hai. Future mein jab bhi `git init` chalega, Git is
                    setting ko padh kar pehli branch ka naam "main" rakhega (warna
                    apne built-in default se).

VISUAL FLOW:        git config --global init.defaultBranch main
                            |
                            v
                    ~/.gitconfig → [init] defaultBranch = main
                            |
                            v
                    future `git init` → branch ka naam: main

VARIATIONS:         Value kuch bhi rakh sakte ho, par industry mein "main" standard:
                      git config --global init.defaultBranch main    ← recommended
                      git config --global init.defaultBranch trunk   ← kuch teams
                    Per-repo override: ek specific repo banate waqt
                      git init --initial-branch=dev   (ya -b dev)

REAL-WORLD USE CASE: Modern teams/companies "main" use karti hain. Yeh setting lagane
                    se har naya repo seedha standard par shuru hota hai — GitHub par
                    push karte waqt branch naam mismatch nahi hota.

COMMON ERRORS:      - Bahut purana Git (2.28 se pehle) → yeh setting effect nahi
                      karti. Fix: Git update karo.
                    - Pehle se bana hua repo (master branch) is setting se apne aap
                      rename nahi hota — yeh sirf FUTURE `git init` par lagta hai.
                      Purani branch rename karni ho to: git branch -m master main.

BEST PRACTICES:     - Setup ke time ek baar "main" set kar do (modern standard)
                    - Nayi + purani machines par consistent rakho (sab "main")
                    - Naye projects ke liye "master" naam avoid karo

PRACTICE:
  Easy:        Setting lagao: git config --global init.defaultBranch main
  Medium:      Confirm karo: git config --global init.defaultBranch  (main aaye)
  Challenging: Socho — agar pehle se "master" wala repo hai aur aap "main" chahte
               ho, to kaunsa command branch rename karega? (git branch -m master main)

INTERVIEW QUESTIONS:
  Q1: init.defaultBranch kya karta hai?
  A1: Naye `git init` repos ki pehli branch ka default naam set karta hai (modern mein "main").

  Q2: "master" se "main" kyun shift hua?
  A2: Industry/community ne inclusive aur standard naming ke liye "main" apnaya;
      GitHub ne bhi default "main" kar diya.

  Q3: Kya yeh setting purane repos ki branch rename kar deti hai?
  A3: Nahi — sirf future `git init` par lagti hai. Purani branch ke liye
      `git branch -m master main` use karo.

  Scenario: Aapka `git init` abhi bhi "master" bana raha hai jabki aap "main"
            chahte ho. Kya karein?
  Ans: git config --global init.defaultBranch main set karo (future repos ke liye).
       Jo repo already bana hai usme git branch -m master main se rename karo.
```

---

## ✅ Full Setup — ek saath (copy-paste reference)

Nayi machine par ek baar yeh chala lo (apna asli naam/email daal kar):

```bash
# 1. Verify Git installed
git --version

# 2. Apna naam set karo
git config --global user.name "Your Name"

# 3. Apna email set karo
git config --global user.email "you@example.com"

# 4. Modern default branch "main" set karo
git config --global init.defaultBranch main

# 5. Sab verify karo
git config --list
```

> ✅ **Module 3 complete!** Ab Git aapki identity jaanta hai aur `student-portfolio` folder (Module 2) ready hai. **Module 4 mein** hum isi folder ke andar `git init` chalayenge, pehli file banayenge, aur **pehla commit** karenge. 🚀

---

## 🧠 Quick Recap

- Git install: **Windows** (git-scm.com → Git Bash), **Linux** (`apt`/`dnf`), **macOS** (`brew`/`xcode-select`)
- **Git Bash** = Windows par Unix-style terminal (course ke liye recommended)
- **VS Code** Git ko detect kar leta hai; Source Control panel + integrated terminal
- `git --version` → install verify
- `git config --global user.name / user.email` → commit identity (naam + email)
- `git config --list` → saari settings verify
- `git config --global init.defaultBranch main` → naye repos "main" se shuru
- Config 3 levels: **system < global < local** (local sabse upar priority)

---

# 📝 Practice Pack — Module 3

## Part A — 5 MCQs

**Q1.** Git install hua ya nahi — sabse pehle kaunsi command chalaoge?
- a) `git config --list`
- b) `git --version`
- c) `git init`
- d) `git status`

**Q2.** `git config --global user.name "..."` mein `--global` ka matlab?
- a) Sirf current repo ke liye setting
- b) Is computer ke saare repos ke liye setting
- c) Pure internet ke liye setting
- d) GitHub account ke liye setting

**Q3.** Aapne naam set kiya aur koi output nahi aaya. Iska matlab?
- a) Error hua
- b) Command safal rahi (no output = success); verify karo value padhkar
- c) Git crash ho gaya
- d) Internet nahi hai

**Q4.** Saari current Git settings ek saath dekhne ki command?
- a) `git settings`
- b) `git config --show`
- c) `git config --list`
- d) `git --version`

**Q5.** `git config --global init.defaultBranch main` kis par asar daalta hai?
- a) Pehle se bane repos ki branch turant rename kar deta
- b) Future `git init` par pehli branch ka naam "main" karta hai
- c) GitHub par repo banata hai
- d) Current branch delete karta hai

---

## Part B — 3 Command-Based Exercises

**C1.** Nayi machine imagine karo. Shuru se Git identity set karne ke liye saare commands sahi order mein likho (verify samet). Apna naam "Amit Verma", email "amit@example.com" use karo.

**C2.** Sirf apna configured email wapas dekhne (value confirm karne) ka command likho — do tareeke (direct key padhna, aur list se).

**C3.** Ek command likho jo batata hai ki har setting kis file se aa rahi hai (origin ke saath).

---

## Part C — 2 Debugging Questions 🐛

**D1.** Student commit karne ki koshish karta hai aur Git bolta hai:
```
Author identity unknown
*** Please tell me who you are.
```
Problem kya hai aur kaunse 2 commands se fix hoga?

**D2.** Ek developer ke GitHub par commits dikh to rahe hain par unke **profile se link nahi** ho rahe (green squares nahi). Local naam-email set hai. Sabse sambhav kaaran kya hai aur fix?

---

## Part D — 1 Real-World Scenario 🌍

**S1.** Aapko ek **office laptop** par Git set karna hai jahan: (a) saare personal projects aapke personal naam/email se hon, par (b) ek specific company repo `payroll-app` ke andar office naam `amit.verma` aur office email `amit@company.example.com` se commits hon. Batao kaunse commands --global se chalenge aur kaunse --local se (aur kahan se chalane padenge).

---

## Part E — 1 Assignment 📄

**A1.** Apni machine par Git puri tarah set karo aur ek chhoti report (apni copy/markdown) banao jisme:
1. `git --version` ka output (aapka version)
2. Aapke set kiye naam + email (email ko example.com se mask kar sakte ho report mein)
3. `git config --global init.defaultBranch` ka output (main aana chahiye)
4. `git config --list` ka relevant part (user.name, user.email, init.defaultBranch lines)
5. Ek line: aapne VS Code + Git integration verify kiya? (haan/nahi)

Yeh confirm karta hai ki aap Module 4 (`git init` + first commit) ke liye fully ready ho.

---

# ✅ ANSWER KEY — Module 3

## Part A — MCQ Answers

**Q1 → (b)** `git --version` — install verify karne ka pehla step (`git init`, `git status` to install ke baad hi chalenge).

**Q2 → (b)** `--global` = is computer ke **saare repos** ke liye (aapke user ke). `--local` hota sirf current repo ke liye.

**Q3 → (b)** Config commands safal hone par **koi output nahi** detin ("no output = success"). Verify ke liye value wapas padho (`git config --global user.name`).

**Q4 → (c)** `git config --list` saari effective settings (system + global + local merged) dikhata hai.

**Q5 → (b)** Yeh setting sirf **future `git init`** par lagti hai (pehli branch "main"). Purane repos auto-rename nahi hote.

## Part B — Command Answers

**C1:**
```bash
git --version
git config --global user.name "Amit Verma"
git config --global user.email "amit@example.com"
git config --global init.defaultBranch main
git config --list
```

**C2:**
```bash
git config --global user.email          # direct key padhna
# ya:
git config --global --list              # list mein user.email dhoondho
```

**C3:**
```bash
git config --list --show-origin
```

## Part C — Debugging Answers

**D1:** Git ko author identity nahi pata — naam/email set nahi hue. Fix:
```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```
Phir dobara commit karo.

**D2:** Sabse sambhav kaaran — **commit email GitHub account ke email se match nahi karta**. GitHub commits ko email se account se link karta hai. Fix: `git config --global user.email` ko wahi email daalo jo GitHub par registered hai (ya GitHub ka noreply email).

## Part D — Scenario Answer

**S1 (sample):**
```bash
# Personal default — poori machine ke liye (--global)
git config --global user.name "Amit Verma"
git config --global user.email "amit@example.com"

# Ab payroll-app repo ke ANDAR jao, phir --local se office identity
cd payroll-app
git config --local user.name "amit.verma"
git config --local user.email "amit@company.example.com"
```
`--local` sirf us repo ke andar chalti hai aur global ko us repo ke liye override kar deti hai. Confirm: us folder mein `git config --list --show-origin`.

## Part E — Assignment Check

**A1 checklist:**
- ✅ `git --version` number aaya
- ✅ user.name aur user.email set + verify (report mein email masked OK)
- ✅ init.defaultBranch = main
- ✅ `git config --list` mein teeno lines dikh rahi hain
- ✅ VS Code Git integration verify kiya
Sab tick? Aap Module 4 ke liye ekdam ready ho! 🎉

---

> **Next:** [Module 4 — First Git Repository](./module-04-first-repository.md) — ab `student-portfolio` ko asli Git repo banayenge (`git init`) aur pehla commit karenge!
