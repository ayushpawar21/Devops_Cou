# Module 10 — GitHub (Web Platform)

> **Level 3 — Branching, Merging & GitHub**
> Language: **Simple Hinglish**
> Project: **`student-portfolio`**

---

## 0. Is Module Se Pehle Kahan The? (Continuity)

Abhi tak humne `student-portfolio` sirf **apne computer par (local)** banaya hai:

- Module 4 mein `git init` kiya → repository bani.
- Module 5–7 mein files add ki, commits banaye, `.gitignore` laga.
- Module 8–9 mein ek `feature` branch banayi, usmein kaam kiya, aur `main` mein **merge** bhi kar diya.

Yani abhi state kuch aisi hai:

```
student-portfolio/   (sirf aapke laptop par)
├── index.html
├── style.css
├── about.html
├── .gitignore
└── .git/            ← saari history yahin, local
```

```
$ git log --oneline
a1b2c3d (HEAD -> main) Merge branch 'feature'
f4e5d6c Add about page (feature)
9c8b7a6 Add styling
1a2b3c4 Add homepage
0d9e8f7 Initial commit
```

> **Problem:** Agar laptop kho gaya, chori ho gaya, ya hard disk crash ho gayi → **saara kaam gaya**. Dusre log aapka code dekh bhi nahi sakte. Team ke saath kaam karna impossible.
>
> **Solution:** Code ko internet par ek safe jagah rakho jahan se backup bhi rahe aur log collaborate bhi kar sakein → **GitHub**.

Is module mein hum **GitHub account** banayenge, **online repository** banayenge, **README.md** add karenge. **Module 11** mein hum apne local repo ko GitHub se **connect** karke `push` karenge.

---

## 1. Git vs GitHub — Sabse Bada Confusion, Pehle Clear Karo

Yeh **90% beginners** confuse karte hain. Ise ek baar achhe se samajh lo:

| | **Git** | **GitHub** |
|---|---------|------------|
| Kya hai? | Ek **software/tool** jo aapke computer par chalta hai | Ek **website / company** (ab Microsoft ki) |
| Kaam | Version control — commits, branches, history | Git repositories ko **online host** karna + collaboration features |
| Kahan chalta hai? | Terminal mein (`git ...` commands) | Browser mein (web platform) |
| Internet chahiye? | Nahi, offline bhi chalta hai | Haan, website hai |
| Banaya | Linus Torvalds ne (2005) | Alag company ne (2008), ab Microsoft |
| Alternatives | (Git ka koi alternative nahi, yeh khud ek tool hai) | GitLab, Bitbucket, Gitea |

**Simple analogy:**

> **Git = MS Word** (software jo document likhta/edit karta hai, aapke computer par).
> **GitHub = Google Drive** (jahan aap document upload karke save/share karte ho).

Aap Git ko **bina** GitHub ke use kar sakte ho (pura offline). Lekin GitHub ko use karne ke liye andar-andar Git hi chalta hai.

> **IMPORTANT:** Is module mein jo bhi hum karenge — account banana, repo banana, README likhna, Pull Request, Issue, Fork — yeh sab **GitHub ke web platform features** hain, Git commands NAHI. Git commands Module 11 mein aayengi. Jahan bhi "Git command" aayegi, main saaf-saaf bataunga.

---

## 2. GitHub Account Setup (Step-by-Step)

> **Yeh ek GitHub feature hai, Git command nahi.** Sab browser mein hoga.

### Steps

1. Browser kholo → `https://github.com` par jao.
2. Right-top par **"Sign up"** button par click karo.
3. **Email** daalo (koi bhi valid email, e.g. personal Gmail).
4. **Password** banao — strong rakho (15+ characters ya mix of letters/numbers/symbols).
5. **Username** choose karo — yeh aapki public identity hai. Hum is course mein placeholder ke roop mein **`your-username`** use karenge.
   - Username public hota hai, professional rakho (e.g. `rahul-sharma`, `priyadev`). Email ka prefix ya random numbers avoid karo.
6. GitHub ek **puzzle/captcha** dega (verify karo ki aap robot nahi ho).
7. Email par aaye **verification code** ko daalo.
8. Kuch optional questions (team size, kaam kya karte ho) → skip kar sakte ho.
9. **Free plan** select karo (student ke liye kaafi hai).

**Screenshot (described):**
> Sign-up page par ek white box dikhega jismein upar GitHub ka octocat logo hai, phir "Email", "Password", "Username" fields ek ke neeche ek. Har field sahi bharne par left side green tick (✓) aata hai. Last mein neeche mota "Create account" button.

**Account ban gaya? Verify karo:**
- Top-right corner par aapki profile icon dikhegi.
- Address bar mein `https://github.com/your-username` kholne par aapki profile page khulegi.

> **Tip:** Students ke liye **GitHub Student Developer Pack** (free tools, free private repos extras) — `https://education.github.com/pack` par apply kar sakte ho (college email se).

---

## 3. GitHub Repository Create Karna (Web Se)

> **Yeh GitHub feature hai, Git command nahi.** Dhyan do: `git init` (Module 4) ne **local** repo banaya tha. Yeh steps **online (remote)** repo banate hain.

### Project continuity: hum `student-portfolio` naam ki repo banayenge

### Steps

1. GitHub par logged-in ho → top-right par **"+"** icon → **"New repository"** par click.
   - Ya seedhe `https://github.com/new` kholo.
2. **Repository name**: `student-portfolio` likho.
   - (Best practice: lowercase, words ko `-` se jodo, spaces na do.)
3. **Description** (optional): `My personal portfolio website` jaisa likho.
4. **Public / Private** choose karo (neeche Section 7 mein detail).
   - Abhi ke liye **Public** rakhte hain.
5. **"Add a README file"** checkbox:
   - Agar aap pehli baar ek **naya** blank repo bana rahe ho → tick kar sakte ho.
   - **LEKIN** hamara case alag hai: hamari local repo mein **already commits hain**. Agar hum README/`. gitignore`/license yahan add karte hain, to GitHub pehle se ek commit bana dega, aur phir local se push karte waqt **conflict/"rejected"** error aa sakta hai.
   - Isliye **abhi README checkbox ko KHAALI (unchecked) chhodo**. README hum thodi der mein alag se add karenge. (Push Module 11 mein.)
6. **Add .gitignore** → "None" (humne local mein pehle hi `.gitignore` banayi hai).
7. **Choose a license** → abhi "None" (baad mein add kar sakte ho).
8. Neeche **"Create repository"** (green button) par click.

**Screenshot (described):**
> "Create a new repository" page. Upar "Owner" dropdown (`your-username`) + ek `/` + "Repository name" box jahan `student-portfolio` likha hai. Neeche Public/Private ke do radio buttons (Public ke saath globe icon, Private ke saath lock icon). Sabse neeche green "Create repository" button.

**Repo ban gaya? Ab kya dikhega:**
> Kyunki humne khaali repo banayi (bina README), GitHub ek **"Quick setup"** page dikhayega jismein ek URL hogi:
> `https://github.com/your-username/student-portfolio.git`
> Aur commands likhi hongi jaise `git remote add origin ...` aur `git push -u origin main`.
>
> **Yeh wahi commands hain jo hum Module 11 mein chalayenge.** Abhi sirf is URL ko note kar lo — ise hi "**remote URL**" kehte hain.

> **Yaad rakho:** Ab aapke paas DO repository hain —
> 1. **Local** (laptop par, commits ke saath) — Module 4 mein `git init` se bani.
> 2. **Remote** (GitHub par, abhi khaali) — abhi web se bani.
> Dono ko connect karna Module 11 ka kaam hai.

---

## 4. Authentication — GitHub Aapko Kaise Pehchanega?

Jab aap local se GitHub par code **push** (upload) karoge, GitHub ko verify karna hoga ki "yeh sach mein `your-username` hi hai". Isi ko **authentication** kehte hain.

**Teen tareeke hain:**

1. **HTTPS + Personal Access Token (PAT)** — URL `https://...` se.
2. **SSH keys** — URL `git@github.com:...` se.
3. (GitHub CLI `gh` / Git Credential Manager — yeh bhi andar PAT/SSH hi use karte hain.)

> **BADI BAAT (zaroori):** Pehle log HTTPS par apna **GitHub password** daal dete the. **13 August 2021 se GitHub ne password authentication BAND kar diya.** Ab HTTPS par password ki jagah **Personal Access Token (PAT)** chahiye. Agar aap purana password daaloge to error aayega:
>
> ```
> remote: Support for password authentication was removed on August 13, 2021.
> remote: Please use a personal access token instead.
> fatal: Authentication failed for 'https://github.com/your-username/student-portfolio.git/'
> ```

Ab teeno tareeke detail mein.

---

### 4A. HTTPS Authentication + Personal Access Token (PAT)

> **Mix hai:** PAT banana ek **GitHub feature** (web) hai; use karna Git ke saath hota hai (Module 11).

**HTTPS kya hai?** Aapki repo URL aisi dikhti hai:
```
https://github.com/your-username/student-portfolio.git
```
Jab push karoge, Git **username + password** maangega. Password ki jagah ab **PAT** daalna hai.

#### Personal Access Token (PAT) Kyun?
- Password sab jagah same hota hai → leak hua to **pura account** gaya.
- PAT ek **alag token** hai jise aap **limited permissions** aur **expiry date** ke saath banate ho. Leak hua to sirf utni hi permission ka nuksaan, aur aap ise turant **revoke** kar sakte ho.

#### PAT Banana (Step-by-Step, GitHub Web)

Do type ke tokens hote hain: **Fine-grained** (naya, recommended) aur **Classic** (purana, simple). Beginner ke liye Classic simple hai, par fine-grained zyada safe hai. Main Classic dikhata hoon (simple), phir fine-grained ka note.

**Classic PAT:**
1. GitHub par top-right **profile icon** → **Settings**.
2. Left sidebar mein bilkul neeche **"Developer settings"**.
3. **"Personal access tokens"** → **"Tokens (classic)"**.
4. **"Generate new token"** → **"Generate new token (classic)"**.
5. **Note** (naam) daalo: `student-portfolio-laptop` (taaki pata rahe kis kaam ka hai).
6. **Expiration**: 30 ya 90 days choose karo (kabhi "No expiration" mat rakho).
7. **Scopes** (permissions) — checkbox select karo:
   - `repo` → repositories par push/pull (yeh zyadatar kaam ke liye kaafi).
8. Neeche **"Generate token"** par click.
9. GitHub ek token dikhayega jaisa:
   ```
   ghp_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
   ```
   > **BAHUT ZAROORI:** Yeh token **sirf EK BAAR** dikhega. Ise abhi **copy** karke kisi safe jagah (password manager) mein rakho. Page refresh hua to dobara nahi dikhega — phir naya banana padega.

**Screenshot (described):**
> Token generate hone ke baad ek green box mein token string `ghp_...` dikhega, uske bagal mein ek **copy icon** (do overlapping squares). Upar warning: "Make sure to copy your personal access token now. You won't be able to see it again!"

**Fine-grained PAT (naya tareeka, note):** Settings → Developer settings → Personal access tokens → **Fine-grained tokens** → "Generate new token". Yahan aap **specific repository** (sirf `student-portfolio`) aur specific permissions (e.g. Contents: Read and write) choose kar sakte ho. Yeh zyada secure hai kyunki token sirf utni hi power rakhta hai.

#### PAT Kaise Use Karein?
Module 11 mein jab `git push` karoge aur HTTPS URL hoga, Git maangega:
```
Username for 'https://github.com': your-username
Password for 'https://your-username@github.com': ghp_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
```
> **"Password" field mein apna GitHub password NAHI, balki PAT (`ghp_...`) paste karo.**

> **Credential save karna:** Baar-baar token na daalna pade, iske liye:
> ```
> git config --global credential.helper store        # Linux (plain file - kam secure)
> git config --global credential.helper cache         # thodi der ke liye memory mein
> ```
> macOS par by default **Keychain** (`osxkeychain`) use hota hai, Windows par **Git Credential Manager** — yeh token ko securely yaad rakhte hain.

---

### 4B. SSH Authentication (ssh-keygen -t ed25519)

> **Mix hai:** Key banana aapke computer par (`ssh-keygen` — yeh Git command nahi, OS/SSH tool hai); public key add karna **GitHub feature** (web).

**SSH kya hai?** Ek aur, zyada aaram-daayak tareeka. Ek baar set kar lo to **baar-baar password/token nahi** maangta. Repo URL aisi dikhti hai:
```
git@github.com:your-username/student-portfolio.git
```

**Kaise kaam karta hai (analogy):**
> SSH do keys banata hai — ek **private key** (ghar ki chaabi, kabhi kisi ko mat do) aur ek **public key** (tala jo aap GitHub ke darwaze par laga dete ho). GitHub public key se darwaza banata hai; sirf aapki private key use khol sakti hai.

#### Step 1 — SSH Key Banao (Terminal)

**COMMAND (yeh SSH tool ki command hai, Git ki nahi):**
```
ssh-keygen -t ed25519 -C "your-email@example.com"
```

**Syntax breakdown:**
- `ssh-keygen` → key banane wala tool.
- `-t ed25519` → key ka **type**. `ed25519` modern + secure + fast hai (purana `rsa` avoid karo; agar aapka system bahut purana hai to `-t rsa -b 4096`).
- `-C "..."` → ek **comment/label** (aam taur par email), taaki key ko pehchana ja sake.

**Expected output (illustrative):**
```
Generating public/private ed25519 key pair.
Enter file in which to save the key (/Users/you/.ssh/id_ed25519):   ← Enter dabao (default)
Enter passphrase (empty for no passphrase):                          ← optional passphrase
Enter same passphrase again:
Your identification has been saved in /Users/you/.ssh/id_ed25519
Your public key has been saved in /Users/you/.ssh/id_ed25519.pub
The key fingerprint is:
SHA256:AbCdEf1234567890abcdef... your-email@example.com
```

Do files bani:
- `~/.ssh/id_ed25519` → **private key** (SECRET, kabhi share mat karo).
- `~/.ssh/id_ed25519.pub` → **public key** (yeh GitHub par daalni hai).

#### Step 2 — Public Key Copy Karo

```
# macOS
pbcopy < ~/.ssh/id_ed25519.pub

# Linux (xclip install ho to)
xclip -sel clip < ~/.ssh/id_ed25519.pub

# Windows (Git Bash)
cat ~/.ssh/id_ed25519.pub | clip
```
Ya `cat ~/.ssh/id_ed25519.pub` chala ke output manually copy karo. Output aisa:
```
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAI... your-email@example.com
```

#### Step 3 — GitHub Par Public Key Add Karo (Web Feature)
1. GitHub → **profile icon** → **Settings**.
2. Left sidebar → **"SSH and GPG keys"**.
3. **"New SSH key"** button.
4. **Title**: `my-laptop` (koi pehchan).
5. **Key type**: `Authentication Key`.
6. **Key** field mein wo `ssh-ed25519 AAAA...` wali poori line **paste** karo.
7. **"Add SSH key"** par click.

**Screenshot (described):**
> "SSH keys" page par ek "Title" text box, uske neeche ek bada "Key" textarea jahan public key paste hoti hai, aur neeche green "Add SSH key" button.

#### Step 4 — Connection Test Karo (Terminal)
```
ssh -T git@github.com
```
**Expected output (illustrative):**
```
Hi your-username! You've successfully authenticated, but GitHub does not provide shell access.
```
> Yeh message **success** hai (shell access wali line normal hai, ghabrao mat). Agar pehli baar connect kar rahe ho to "Are you sure you want to continue connecting (yes/no)?" aa sakta hai — `yes` likho.

> **HTTPS (PAT) vs SSH — kaunsa chunein?**
> - **HTTPS + PAT**: setup aasaan, firewalls/proxies ke peeche kaam karta hai. Token manage karna padta hai.
> - **SSH**: ek baar setup, baar-baar token nahi. Thoda zyada setup. Professionals aksar SSH pasand karte hain.
> - Beginner ke liye: pehle **HTTPS + PAT** theek hai; comfortable ho jao to SSH par shift ho jao.

---

## 5. public vs private Repositories

> **GitHub feature.** Yeh choose karte waqt decide karte ho (Section 3, step 4) — baad mein Settings se badal bhi sakte ho.

| | **Public** | **Private** |
|---|-----------|-------------|
| Kaun dekh sakta hai? | **Duniya mein koi bhi** (bina login ke bhi) | Sirf aap + jinhe aap invite karo |
| Kaun edit kar sakta hai? | Sirf aap + collaborators (dekhna alag, edit alag) | Sirf aap + collaborators |
| Kab use karein? | Open-source projects, portfolio, resume ke liye code dikhana | Client ka code, secrets, personal/unfinished kaam |
| Cost | Free | Ab free plan mein bhi **unlimited private repos** (pehle paid tha) |
| Search engine par? | Haan, index ho sakta hai | Nahi |

> **Portfolio ke liye `student-portfolio` ko Public rakhna theek hai** — recruiters aapka kaam dekh sakein.
>
> **Warning:** Public repo mein kabhi **passwords, API keys, `.env` files** mat daalo. (Isiliye Module 7 mein `.gitignore` banayi thi.) Galti se push ho gaya to woh internet par aa gaya — rotate/change kar do turant.

**Visibility badalna:** Repo → **Settings** → neeche scroll → **"Danger Zone"** → **"Change repository visibility"**.

---

## 6. README.md Add Karna + Markdown Basics

> **Yeh kaam hum do tareeke se kar sakte hain. Project continuity ke liye hum file ko LOCAL mein banayenge aur Module 11 mein push karenge** — taaki remote blank rahe aur conflict na aaye (Section 3 mein isiliye README checkbox khaali chhoda tha).
>
> (GitHub web se bhi README add ho sakta hai: repo page par "Add a README" button → online editor → "Commit". Par woh ek remote commit bana dega. Hum local wala tareeka use kar rahe hain.)

### README.md kya hai?
- Repo ka **front page / welcome note**. GitHub automatically README ko repo page par **render** karke dikhata hai.
- Isme batate ho: project kya hai, kaise chalao, kaun bana raha hai, etc.
- `.md` = **Markdown** — ek simple text-formatting language.

### Local mein README.md banao (hamari repo mein)

Hum `student-portfolio` folder mein hain:
```
cd student-portfolio
```
File banao (koi bhi editor, ya terminal se):
```
touch README.md
```
VS Code mein kholo (`code README.md`) aur yeh content likho:

```markdown
# Student Portfolio

Mera personal portfolio website — HTML aur CSS se bana.

## Features
- Homepage (`index.html`)
- About page (`about.html`)
- Styling (`style.css`)

## Kaise Chalayein
1. Repo clone karo.
2. `index.html` ko browser mein kholo.

## Author
- **Name:** Your Name
- **GitHub:** [@your-username](https://github.com/your-username)
```

### Markdown Basics (cheat sheet)

| Likho | Dikhega |
|-------|---------|
| `# Heading 1` | sabse bada heading |
| `## Heading 2` | chhota heading |
| `**bold**` | **bold** |
| `*italic*` | *italic* |
| `` `code` `` | inline `code` |
| ` ```  ...  ``` ` | code block (3 backtick) |
| `- item` ya `* item` | bullet list |
| `1. item` | numbered list |
| `[text](url)` | link |
| `![alt](image.png)` | image |
| `> quote` | blockquote |
| `---` | horizontal line |
| `| a | b |` | table |
| `- [ ]` / `- [x]` | checkbox (todo / done) |

> **Markdown Git ka hissa nahi hai** — yeh ek general formatting language hai jo GitHub, Reddit, WhatsApp (thoda), docs sab jagah chalti hai. GitHub ise HTML mein render kar deta hai.

> **Note:** Abhi `README.md` sirf local mein bani hai. Ise commit karna (Git command) aur push karna (Module 11) baaki hai:
> ```
> git add README.md
> git commit -m "Add README with project info"
> ```
> Push Module 11 mein.

---

## 7. Pull Requests (PR) — What / Why / How

> **Yeh GitHub ka SABSE important collaboration feature hai. Git mein "pull request" naam ki koi command NAHI hoti** — yeh GitHub (aur GitLab "merge request") ka web feature hai.

### What — PR kya hai?
Ek **proposal/request**: "Maine ek branch par kuch change kiye hain. Please inhe review karke `main` branch mein **merge** kar lo."

### Why — PR kyun?
- **Seedhe `main` par push karna risky hai** (team ka kaam toot sakta hai).
- PR ek **ruko-dekho-approve karo** step add karta hai:
  - Doosre log **code review** kar sakte hain.
  - **Discussion** ho sakta hai (comments).
  - Automated **tests/checks** chal sakte hain.
  - Approve hone ke baad hi merge.

**Analogy:**
> PR ek **school project submission** jaisa hai: aap apna kaam (branch) teacher (reviewer) ko dete ho. Teacher dekhta hai, comment deta hai, aur theek hone par "accept" (merge) karta hai. Direct notebook mein likh dena = bina review ke push.

### How — PR banana (Step-by-Step)

PR hamesha **do branches ke beech** hota hai: `compare` (aapki feature branch) → `base` (jahan merge karna hai, aam taur par `main`).

**Maan lo aapne ek nayi branch push ki:**
```
git switch -c add-contact-page      # Git command: nayi branch
# ... kaam + commit ...
git push -u origin add-contact-page # Git command: branch GitHub par bheji (Module 11)
```

Ab **GitHub web** par:
1. Repo kholo → GitHub ek yellow banner dikhayega: **"add-contact-page had recent pushes — Compare & pull request"**.
2. Us button par click. (Ya **"Pull requests"** tab → **"New pull request"**.)
3. Upar do dropdown: **base: `main`** ← **compare: `add-contact-page`**. Check karo direction sahi hai.
4. **Title** likho: `Add contact page`.
5. **Description** mein batao kya kiya, screenshots/checklist daalo.
6. Right side se **Reviewers** assign kar sakte ho.
7. **"Create pull request"** par click.

**Screenshot (described):**
> PR page par upar title, neeche ek **"Files changed"** tab jahan diff (green = added lines, red = removed) dikhta hai. Right sidebar mein "Reviewers", "Assignees", "Labels". Neeche conversation thread.

### PR Merge Karna
Review/approve ke baad, PR page par neeche green **"Merge pull request"** button. Teen options:
- **Create a merge commit** → ek merge commit banta hai (history poori rehti hai).
- **Squash and merge** → branch ke saare commits ko **ek** commit mein daba (squash) ke merge.
- **Rebase and merge** → commits ko base ke upar rakhta hai, bina merge commit ke.

Merge ke baad: **"Delete branch"** par click (cleanup).

> **PR vs Git merge:** `git merge` (Module 9) **local** mein branches jodta hai. **PR GitHub par** merge ka ek managed, reviewed tareeka hai (jiske andar aakhir mein merge hi hota hai). Team projects mein hamesha PR use hota hai, direct merge nahi.

---

## 8. Forks

> **GitHub feature.** "Fork" naam ki Git command nahi hai.

### What — Fork kya hai?
Kisi **doosre ke** GitHub repo ki ek **apni poori copy** apne account mein bana lena.

### Why — Fork kyun?
- Aapke paas kisi aur ke repo mein **direct push ka access nahi** hota.
- To aap uski copy (fork) banate ho **apne account** mein, usmein jitna chaho change karo, phir **Pull Request** bhej ke original wale ko suggest karte ho: "mere changes le lo".
- Yahi **open-source contribution** ka tareeka hai.

**Analogy:**
> Fork = kisi recipe ko apni notebook mein **copy** kar lena. Ab aap apni copy mein masala badal sakte ho. Agar aapka version achha hai to original author ko bol sakte ho "yeh change add kar lo" (PR).

### How — Fork karna
1. Doosre ki repo kholo, e.g. `https://github.com/someone/cool-project`.
2. Top-right par **"Fork"** button → **"Create fork"**.
3. Ab repo aapke account mein: `https://github.com/your-username/cool-project`.
4. Ise **clone** karo (Module 11), change karo, push karo apne fork par.
5. Original repo par **Pull Request** kholo (fork → original).

> **Fork vs Clone (Module 11):**
> - **Fork** = GitHub par server-side copy (aapke GitHub account mein nayi repo).
> - **Clone** = GitHub se aapke **computer** par download (`git clone`, Git command).
> Open-source flow: **Fork → Clone → change → push → Pull Request**.

> **Fork vs Branch:** Branch **ek hi repo** ke andar alag line of work hai. Fork **poori nayi repo** (aksar jab aapke paas original par write access nahi).

---

## 9. Issues

> **GitHub feature.** Git se koi lena-dena nahi.

### What — Issue kya hai?
Ek **ticket / note** jahan log batate hain: "yeh bug hai", "yeh feature chahiye", "yeh sawaal hai". Har issue ka ek **number** (#1, #2...) hota hai.

### Why?
- Kaam ko **track** karna (kya karna baaki hai).
- Bugs report karna, discussion karna.
- To-do list ki tarah — team ko pata rehta hai kya pending hai.

### How — Issue banana
1. Repo → **"Issues"** tab → green **"New issue"** button.
2. **Title**: `Contact form submit button kaam nahi kar raha`.
3. **Description**: steps to reproduce, expected vs actual, screenshots.
4. Right sidebar se **Labels** (`bug`, `enhancement`, `question`), **Assignees** (kaun theek karega), **Milestone**.
5. **"Submit new issue"**.

**Screenshot (described):**
> "New issue" page: upar title box, neeche bada markdown description box (Write/Preview tabs ke saath). Right sidebar mein Assignees, Labels, Projects, Milestone.

> **Cool trick:** Commit message ya PR mein `Fixes #5` likho → jab woh PR merge hoga, GitHub **automatically Issue #5 ko band (close)** kar dega. Keywords: `Fixes`, `Closes`, `Resolves`.

---

## 10. Code Reviews

> **GitHub feature** (PR ke andar hota hai).

### What?
PR ke code ko doosra developer **line-by-line dekh ke feedback** deta hai — isi ko code review kehte hain.

### Why?
- Bugs jaldi pakad mein aate hain.
- Code quality aur consistency banti hai.
- Naye developers seekhte hain; knowledge team mein phailta hai.

### How — Review karna (PR → "Files changed" tab)
1. PR kholo → **"Files changed"** tab.
2. Kisi line par hover karo → **blue "+"** icon → us line par **comment** likho.
3. Comment ko **"Start a review"** se batch karo (ek saath saare comments).
4. Saare comments ke baad **"Review changes"** (top-right) → teen options:
   - **Comment** — sirf feedback, koi decision nahi.
   - **Approve** — "mujhe theek lagta hai, merge kar sakte ho". ✅
   - **Request changes** — "pehle yeh theek karo, tab merge". ❌
5. **"Submit review"**.

**Screenshot (described):**
> "Files changed" diff view: left purani line (red), right nayi line (green). Kisi line par comment box khula hai. Top-right par "Review changes" dropdown jismein Comment / Approve / Request changes radio buttons.

**Suggested change (handy feature):** Review comment mein aap ```suggestion``` block likh ke seedha code ka fix propose kar sakte ho — author ek click mein accept kar leta hai.

> **Branch protection (best practice):** Repo Settings → Branches → rule add karke `main` ko lock kar sakte ho taaki **bina PR + approval ke** koi merge na kar paaye. Professional teams aisa hi karti hain.

---

## 11. Poora Module Ek Nazar Mein — Git vs GitHub Map

```
   AAPKA LAPTOP (Git — terminal)            INTERNET (GitHub — browser)
 ┌──────────────────────────────┐        ┌──────────────────────────────┐
 │ student-portfolio/           │        │  github.com/your-username/    │
 │   .git/  (commits, branches) │        │        student-portfolio      │
 │                              │        │                               │
 │  git add / commit / branch   │        │  Repo page · README render    │
 │  git merge  (Module 9)       │        │  Issues · Pull Requests       │
 │                              │        │  Forks · Code Reviews         │
 │  git remote / push / pull ───┼──────► │  (authentication: PAT / SSH)  │
 │       (Module 11)            │  net   │                               │
 └──────────────────────────────┘        └──────────────────────────────┘
      Git COMMANDS (tool)                    GitHub FEATURES (website)
```

**GitHub features (web, NOT Git commands):** account, repo create, README render, public/private, Issues, Pull Requests, Forks, Code Reviews, PAT/SSH key add.
**Git commands (terminal):** `add`, `commit`, `branch`, `merge` — aur Module 11 mein `remote`, `clone`, `fetch`, `pull`, `push`.
**Mix (dono taraf):** PAT banana (web) + use (Git), SSH key banana (`ssh-keygen`, OS tool) + add (web).

---

## 12. Module 10 Practice Pack

> Answer key sabse neeche (Section 13). Pehle khud try karo!

### A. MCQs (5)

**Q1.** Git aur GitHub mein sahi antar kaunsa hai?
- (a) Dono bilkul same cheez hain
- (b) Git ek software/tool hai; GitHub ek website jahan Git repos host hote hain
- (c) GitHub computer par chalta hai, Git website hai
- (d) Git sirf Windows par, GitHub sirf Mac par

**Q2.** GitHub par HTTPS se push karte waqt "Password" ki jagah kya daalna hota hai (2021 ke baad)?
- (a) GitHub account password
- (b) Email ka password
- (c) Personal Access Token (PAT)
- (d) Captcha code

**Q3.** Modern SSH key banane ki sahi command kaunsi hai?
- (a) `git keygen -t rsa`
- (b) `ssh-keygen -t ed25519 -C "email"`
- (c) `git ssh new-key`
- (d) `github-keygen ed25519`

**Q4.** Pull Request ke baare mein kya sach hai?
- (a) Yeh ek Git command hai (`git pull-request`)
- (b) Yeh GitHub ka web feature hai jisse review ke baad merge hota hai
- (c) Yeh code ko delete karta hai
- (d) Yeh repo ko private banata hai

**Q5.** Kisi doosre ke repo ki apne GitHub account mein poori copy banane ko kya kehte hain?
- (a) Clone
- (b) Branch
- (c) Fork
- (d) Merge

### B. Command / Action Exercises (3)

**E1.** `ssh-keygen` se ek `ed25519` key banao jiska comment aapka email ho, phir public key ka content terminal par print karne ki command likho.

**E2.** GitHub web par `student-portfolio` naam ki ek **Public** repo banao, bina README checkbox tick kiye. Jo "remote URL" milti hai use likho (HTTPS form, `your-username` placeholder ke saath).

**E3.** Local `student-portfolio` mein `README.md` banao jismein ek `#` heading, ek bullet list, aur ek link ho. Phir ise stage + commit karne ki Git commands likho (push abhi nahi).

### C. Debugging (2)

**D1.** Student push karte waqt yeh error dekhta hai:
```
remote: Support for password authentication was removed on August 13, 2021.
fatal: Authentication failed for 'https://github.com/your-username/student-portfolio.git/'
```
Kya galat kiya? Kaise theek karein?

**D2.** Student ne `student-portfolio` repo banate waqt "Add a README file" **tick** kar diya, aur ab local se push karte waqt yeh error aa raha hai:
```
! [rejected] main -> main (fetch first)
error: failed to push some refs ...
```
Kyun hua? Isse kaise bacha ja sakta tha?

### D. Real-World Scenario (1)

**S1.** Aap ek open-source project `awesome-css` mein ek typo theek karna chahte ho, par aapke paas us repo par push access nahi hai. Step-by-step batao aap GitHub features (Fork, Clone, PR, etc.) ka use karke apna fix kaise bhejenge — har step par bolo yeh **Git command** hai ya **GitHub web feature**.

### E. Assignment (1)

**A1.** Apni `student-portfolio` repo ke liye:
1. GitHub par repo banao (Public).
2. SSH authentication set up karo (`ssh-keygen` + GitHub par public key add + `ssh -T git@github.com` test).
3. Local mein ek achhi `README.md` likho (heading, features list, author link, kam se kam ek table ya code block). Commit karo.
4. GitHub par ek **Issue** banao: "Add contact page" (label: `enhancement`).
5. Screenshots lo: repo page, SSH keys settings page, open issue.
(Push Module 11 mein hoga — tab tak README local commit hi rahega.)

---

## 13. ANSWER KEY — Module 10

### A. MCQs
- **Q1 → (b)** — Git tool (terminal), GitHub website (host + collaboration).
- **Q2 → (c)** — Password auth 13 Aug 2021 ko band; ab PAT.
- **Q3 → (b)** — `ssh-keygen -t ed25519 -C "email"` (modern, secure).
- **Q4 → (b)** — PR GitHub ka web feature hai, Git command nahi.
- **Q5 → (c)** — Fork (server-side copy apne account mein).

### B. Exercises
**E1.**
```
ssh-keygen -t ed25519 -C "your-email@example.com"
cat ~/.ssh/id_ed25519.pub
```
(Output `ssh-ed25519 AAAA... your-email@example.com` — yeh **public** key hai. Private key `id_ed25519` kabhi print/share mat karo.)

**E2.** Steps: `https://github.com/new` → name `student-portfolio` → Public → README checkbox **khaali** → Create repository.
Remote URL (HTTPS): `https://github.com/your-username/student-portfolio.git`
(SSH form hota: `git@github.com:your-username/student-portfolio.git`)

**E3.** `README.md`:
```markdown
# Student Portfolio

Mera portfolio website.

## Pages
- Home
- About

[GitHub](https://github.com/your-username)
```
Git commands:
```
git add README.md
git commit -m "Add README with project info"
```
(Push Module 11 mein.)

### C. Debugging
**D1.** Student ne HTTPS par **GitHub password** daala, jo 2021 se band hai. **Fix:** ek **Personal Access Token (PAT)** banao (Settings → Developer settings → Tokens → scope `repo`) aur push par "Password" field mein wo `ghp_...` token paste karo. (Ya SSH set up kar lo.)

**D2.** README tick karne se GitHub ne remote par ek **commit** bana diya, aur local history se woh commit **alag** thi — isliye push "rejected (fetch first)" hua (non-fast-forward). **Bachne ka tareeka:** naye repo ke liye README checkbox **khaali** chhodo jab local mein already commits hon. **Theek karna (Module 11 preview):** pehle `git pull origin main --allow-unrelated-histories` karke merge karo, phir push.

### D. Scenario
**S1.** Open-source fix flow:
1. **Fork** original `awesome-css` repo → apne account mein copy. *(GitHub web feature)*
2. Apne fork ko **clone** karo: `git clone git@github.com:your-username/awesome-css.git` *(Git command)*
3. Nayi branch: `git switch -c fix-typo` *(Git command)*
4. Typo theek karo, `git add` + `git commit -m "Fix typo in README"` *(Git commands)*
5. `git push -u origin fix-typo` *(Git command — Module 11)*
6. GitHub par apne fork se original repo ki taraf **Pull Request** kholo. *(GitHub web feature)*
7. Maintainer **code review** karta hai, approve → merge. *(GitHub web feature)*

### E. Assignment
Self-check:
- Repo page par description dikh raha? Public (globe icon)?
- `ssh -T git@github.com` ne `Hi your-username!...` diya?
- README GitHub-style render hoke dikhega (push ke baad); abhi local commit `git log` mein dikhe.
- Issue #1 open, label `enhancement` laga.

---

> **Aage:** Module 11 — **Remote Commands**. Ab hum is local `student-portfolio` ko is GitHub repo se **connect** (`git remote add origin ...`) karke **push** karenge, aur `fetch`/`pull`/`clone` seekhenge.
