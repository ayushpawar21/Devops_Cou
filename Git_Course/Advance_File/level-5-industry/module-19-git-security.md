# MODULE 19 — Git Security 🔐

> **Level 5 — Industry Workflows & CI/CD**
> Language: Simple Hinglish | Framework: [TEACHING-FRAMEWORK.md](../TEACHING-FRAMEWORK.md)
> Project: `student-portfolio`

---

## Is module mein kya seekhoge?

Ab tak aapne Git use karna seekha. Par **industry mein Git ke saath security sabse important cheez hai.** Agar aapki key leak ho gayi, ya galti se password commit ho gaya, ya koi galat force push ho gaya — to poori team ka kaam kharab ho sakta hai, ya company ka data chori ho sakta hai.

Is module mein hum seekhenge:

1. **SSH keys** — password ke bina secure authentication (`ssh-keygen -t ed25519`)
2. **Authentication methods** — HTTPS vs SSH, kaunsa kab use karein
3. **Personal Access Tokens (PAT)** — fine-grained vs classic, least privilege
4. **Secret scanning** — secret leak hone se bachao, `git-secrets`, aur leak ho jaye to kya karein (ROTATE!)
5. **Signed commits** — GPG/SSH signing, "Verified" badge
6. **Safe force pushing** — `--force-with-lease` vs `--force`
7. **Branch protection rules** — important branches ko lock karna
8. **GitHub rulesets** — modern, flexible protection

> **Golden Rule (poore module mein):** Real credentials kabhi expose nahi. Hum hamesha placeholder use karenge jaise `ghp_xxxxxxxxxxxx`, `your-username`, `AKIAIOSFODNN7EXAMPLE`. SHA values illustrative hain (fake, bas samajhne ke liye).

---

# PART 1 — SSH Keys 🔑

## Analogy pehle

Socho GitHub ek building hai. Do tarike hain andar jaane ke:

- **HTTPS + password/token** = har baar guard ko password batana (baar-baar type karna padta hai).
- **SSH key** = aapke paas ek special **ID card** (private key) hai, aur building ke paas uski **photocopy** (public key). Ek baar card bana liya, phir bina password ke andar aa jao.

SSH key ka **do hisse** hote hain:
- **Private key** (`id_ed25519`) — YEH AAPKE PAAS RAHTI HAI, KABHI KISI KO MAT DO. (ID card)
- **Public key** (`id_ed25519.pub`) — yeh GitHub ko deni hai. (photocopy, jisse public share kar sakte ho)

---

## Command 1 — `ssh-keygen` (SSH key banana)

```
COMMAND:            ssh-keygen -t ed25519 -C "your-email@example.com"
PURPOSE:            Ek nayi SSH key pair (private + public) banata hai.
WHY:                Taaki GitHub se bina password ke, securely connect kar sako.
```

**WHY DO WE NEED THIS?**
Baar-baar password/token type karna irritating + unsafe hai. SSH key ek baar setup karo, phir `git push`/`git pull` bina password ke chalega.

**REAL-LIFE ANALOGY:**
Office ka access card ek baar ban gaya, phir roz reception pe ID verify karane ki zaroorat nahi.

**SYNTAX:**
```bash
ssh-keygen -t <algorithm> -C "<comment/email>"
```

**SYNTAX BREAKDOWN:**
| Part | Matlab |
|------|--------|
| `ssh-keygen` | Key banane ka tool |
| `-t ed25519` | Algorithm type. `ed25519` modern, fast, aur secure hai (recommended). Purana `rsa` bhi chalta hai. |
| `-C "email"` | Comment — usually apna email, taaki key pehchaan sako |

**PREREQUISITES:**
- Git installed (Git Bash SSH tools deta hai Windows pe)
- Terminal / Git Bash khula ho

**BEFORE STATE:**
`~/.ssh/` folder khaali ho sakta hai ya exist nahi karta.

**PRACTICAL DEMO:**
```bash
ssh-keygen -t ed25519 -C "your-email@example.com"
```

**EXPECTED OUTPUT (illustrative):**
```
Generating public/private ed25519 key pair.
Enter file in which to save the key (/Users/your-username/.ssh/id_ed25519):
Enter passphrase (empty for no passphrase):
Enter same passphrase again:
Your identification has been saved in /Users/your-username/.ssh/id_ed25519
Your public key has been saved in /Users/your-username/.ssh/id_ed25519.pub
The key fingerprint is:
SHA256:AbCdEf1234ILLUSTRATIVExyz... your-email@example.com
The key's randomart image is:
+--[ED25519 256]--+
|       .o+o      |
|      . .o .     |
|   ... o  o      |
+----[SHA256]-----+
```

> **Teen prompts aaye:**
> 1. **File location** — Enter dabao (default hi best hai).
> 2. **Passphrase** — ek extra password. **Set karna recommended** (agar laptop chori ho to private key useless rahegi). Empty bhi rakh sakte ho beginner ke liye.
> 3. **Confirm passphrase** — wahi dubaara.

**AFTER STATE:**
```
~/.ssh/
├── id_ed25519        <- PRIVATE key (secret! share mat karo)
└── id_ed25519.pub    <- PUBLIC key (GitHub ko dena hai)
```

**INTERNAL WORKING (beginner → deep):**
- `ssh-keygen` ek **asymmetric key pair** banata hai.
- Private key ke paas ek secret number hai; public key usi se math se derive hoti hai.
- Jo cheez public key se "lock" hoti hai, sirf private key "unlock" kar sakti hai — aur ulta bhi (signing).
- Ed25519 ek **elliptic curve** algorithm use karta hai: chhoti key, zyada speed, strong security.

**VARIATIONS:**
| Command | Kab |
|---------|-----|
| `ssh-keygen -t ed25519 -C "email"` | Modern default (recommended) |
| `ssh-keygen -t rsa -b 4096 -C "email"` | Agar purana system ed25519 support na kare |
| `ssh-keygen -t ed25519 -f ~/.ssh/github_key` | Custom filename (multiple accounts ke liye) |

**COMMON MISTAKES:**
- Private key (`id_ed25519`, bina `.pub`) ko GitHub pe upload kar dena. ❌ KABHI NAHI. Sirf `.pub` wali deni hai.
- Passphrase bhool jaana (koi recovery nahi — nayi key banani padegi).

**BEST PRACTICES:**
- `ed25519` use karo.
- Passphrase set karo (laptop safe rahega).
- Har machine pe alag key; purani leak ho to sirf usi ko revoke karo.

---

## Command 2 — `ssh-agent` + `ssh-add` (key ko memory mein load karna)

```
COMMAND:            eval "$(ssh-agent -s)"  &&  ssh-add ~/.ssh/id_ed25519
PURPOSE:            ssh-agent key ko yaad rakhta hai, taaki passphrase baar-baar na poochhe.
WHY:                Passphrase set ki hai to har push pe type na karna pade.
```

**ANALOGY:**
`ssh-agent` ek **trusted assistant** hai jo aapka ID card jeb mein rakhta hai. Jab bhi door khulwana ho, woh khud card dikha deta hai — aapko baar-baar nikalna nahi padta.

**PRACTICAL DEMO:**
```bash
# 1. Agent start karo (background process)
eval "$(ssh-agent -s)"

# 2. Apni private key agent mein add karo
ssh-add ~/.ssh/id_ed25519
```

**EXPECTED OUTPUT (illustrative):**
```
Agent pid 59566
Enter passphrase for /Users/your-username/.ssh/id_ed25519:
Identity added: /Users/your-username/.ssh/id_ed25519 (your-email@example.com)
```

**OS DIFFERENCES:**
| OS | Note |
|----|------|
| **macOS** | `ssh-add --apple-use-keychain ~/.ssh/id_ed25519` — Keychain mein save ho jati hai, reboot ke baad bhi. |
| **Linux** | `eval "$(ssh-agent -s)"` phir `ssh-add`. |
| **Windows** | Pehle agent enable karo: `Get-Service ssh-agent \| Set-Service -StartupType Automatic` phir `Start-Service ssh-agent` (PowerShell as Admin), phir `ssh-add`. |

**TROUBLESHOOTING:**
- `Could not open a connection to your authentication agent` → agent start nahi hua. `eval "$(ssh-agent -s)"` chalao.

---

## Command 3 — Public key GitHub pe add karna

**PRACTICAL DEMO (public key copy karo):**
```bash
# macOS
pbcopy < ~/.ssh/id_ed25519.pub

# Linux (xclip install hona chahiye)
xclip -selection clipboard < ~/.ssh/id_ed25519.pub

# Windows (Git Bash)
cat ~/.ssh/id_ed25519.pub | clip

# Ya bas print karke manually copy karo:
cat ~/.ssh/id_ed25519.pub
```

**EXPECTED OUTPUT:**
```
ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILLUSTRATIVEkeydata1234567890 your-email@example.com
```

**GitHub pe steps:**
1. GitHub → top-right profile → **Settings**
2. Left sidebar → **SSH and GPG keys**
3. **New SSH key** button
4. **Title:** `My Laptop 2026` (pehchaan ke liye)
5. **Key type:** Authentication Key
6. **Key:** paste karo (poori `ssh-ed25519 ...` line)
7. **Add SSH key**

---

## Command 4 — `ssh -T git@github.com` (connection test)

```
COMMAND:            ssh -T git@github.com
PURPOSE:            Test karta hai ki SSH setup sahi hai ya nahi.
WHY:                Push karne se pehle confirm karna ki GitHub aapko pehchaanta hai.
```

**PRACTICAL DEMO:**
```bash
ssh -T git@github.com
```

**EXPECTED OUTPUT (pehli baar — fingerprint confirm):**
```
The authenticity of host 'github.com (140.82.xxx.xxx)' can't be established.
ED25519 key fingerprint is SHA256:+DiY3wvvV6TuJJhbpZisF/zLDA0zPMSvHdkr4UvCOqU.
Are you sure you want to continue connecting (yes/no/[fingerprint])?
```
> `yes` type karo. (Yeh GitHub ka official fingerprint hai — docs pe verify kar sakte ho.)

**EXPECTED OUTPUT (success):**
```
Hi your-username! You've successfully authenticated, but GitHub does not provide shell access.
```

> **"does not provide shell access" koi error NAHI hai.** Yeh normal hai — iska matlab authentication kaam kar gaya. GitHub bas terminal shell nahi deta, Git operations chalenge.

**SYNTAX BREAKDOWN:**
| Part | Matlab |
|------|--------|
| `ssh` | SSH client |
| `-T` | Pseudo-terminal disable (test ke liye) |
| `git@github.com` | user `git` @ host `github.com` |

**TROUBLESHOOTING:**
| Error | Fix |
|-------|-----|
| `Permission denied (publickey)` | Public key GitHub pe add nahi hui, ya agent mein key load nahi. `ssh-add -l` se check karo. |
| `Connection timed out` | Firewall port 22 block kar raha. Try SSH over HTTPS port: `ssh -T -p 443 git@ssh.github.com` |

---

# PART 2 — Authentication Methods: HTTPS vs SSH

**Do tarike GitHub se baat karne ke:**

| | HTTPS | SSH |
|---|-------|-----|
| **Remote URL** | `https://github.com/your-username/repo.git` | `git@github.com:your-username/repo.git` |
| **Authentication** | Username + **Personal Access Token** (password nahi!) | SSH key pair |
| **Setup** | Aasaan (bas token) | Thoda setup (key banana) |
| **Firewall** | Port 443 (kabhi block nahi hota) | Port 22 (kabhi-kabhi block) |
| **Best for** | Public networks, quick start, CI | Daily dev work, apni machine |

> **Important:** GitHub ne **August 2021 se password authentication band kar diya.** HTTPS pe "password" ki jagah ab **Personal Access Token (PAT)** daalte hain.

**Remote switch karna (HTTPS → SSH):**
```bash
# Current remote dekho
git remote -v
# origin  https://github.com/your-username/student-portfolio.git (fetch)

# SSH pe switch
git remote set-url origin git@github.com:your-username/student-portfolio.git

# Verify
git remote -v
# origin  git@github.com:your-username/student-portfolio.git (fetch)
```

---

# PART 3 — Personal Access Tokens (PAT) 🎟️

## Analogy

PAT ek **hotel room key card** jaisa hai. Master key (aapka account password) sabko nahi dete. Guest ko ek **limited card** dete hain jo sirf uske room (specific repo) ka, sirf kuch din ke liye (expiry) kaam karta hai. Kho gaya to bas woh ek card deactivate karo.

## Do tarah ke PAT

| | **Classic Token** | **Fine-grained Token** (recommended) |
|---|------------------|--------------------------------------|
| **Scope** | Poore account pe broad scopes (`repo`, `workflow`...) | Specific repos, granular permissions |
| **Expiry** | Optional (danger: no-expiry) | Mandatory expiry |
| **Access** | Saare repos + orgs | Sirf jo repos select karo |
| **Control** | Kam | Zyada — **least privilege** easy |

## Least Privilege Principle (SABSE IMPORTANT)

> **Sirf utni permission do jitni zaroori hai. Na ek zyada.**

Example: Agar token sirf code pull karne ke liye chahiye (read-only CI), to **write/admin mat do.** Leak ho jaye to damage minimal.

## PAT banana (Fine-grained)

1. GitHub → **Settings** → **Developer settings** (sabse neeche)
2. **Personal access tokens** → **Fine-grained tokens**
3. **Generate new token**
4. **Token name:** `ci-deploy-student-portfolio`
5. **Expiration:** 30 days (jitna chhota utna safe)
6. **Repository access:** "Only select repositories" → `student-portfolio` chuno
7. **Permissions:** sirf jo chahiye — e.g. `Contents: Read and write`, `Pull requests: Read`
8. **Generate token**
9. Token dikhega **ek hi baar:** `github_pat_xxxxxxxxxxxxxxxxxxxx` — SAFE JAGAH COPY KARO.

**Token use karna (HTTPS push):**
```bash
git push origin main
Username for 'https://github.com': your-username
Password for 'https://your-username@github.com': github_pat_xxxxxxxxxxxx   <- token, NOT real password
```

> **Token ko password manager / secrets vault mein rakho. Code mein, chat mein, screenshot mein KABHI mat daalo.**

**CI/CD mein PAT:**
GitHub Actions mein already `${{ secrets.GITHUB_TOKEN }}` milta hai (auto, scoped). Custom PAT chahiye to repo → Settings → Secrets → **Actions secrets** mein daalo, phir `${{ secrets.MY_PAT }}` se use karo. **Workflow file mein plain token kabhi mat likho.**

---

# PART 4 — Secret Scanning 🚨 (Leak se bachao)

## Problem

Developers galti se yeh commit kar dete hain:
- AWS keys (`AKIAIOSFODNN7EXAMPLE`)
- Database passwords
- API keys (`sk_live_xxxx`)
- `.env` files

Ek baar push ho gaya → **poori history mein hamesha ke liye.** Agar public repo hai → seconds mein bots chura lete hain.

## Layer 1 — Prevention: `.gitignore`
```bash
# .gitignore mein add karo
.env
*.pem
secrets.json
credentials/
```

## Layer 2 — `git-secrets` (commit se pehle rok do)

```
COMMAND:            git secrets --scan
PURPOSE:            Commit karne se pehle secrets detect karke rok deta hai.
WHY:                Galti se key commit na ho — pre-commit hook kaam karta hai.
```

**Install (macOS):**
```bash
brew install git-secrets
```

**Repo mein setup:**
```bash
cd /path/to/student-portfolio
git secrets --install          # pre-commit hook lagao
git secrets --register-aws     # AWS key patterns register karo
```

**EXPECTED OUTPUT (illustrative):**
```
✓ Installed commit-msg hook (.git/hooks/commit-msg)
✓ Installed pre-commit hook (.git/hooks/pre-commit)
✓ Installed prepare-commit-msg hook (.git/hooks/prepare-commit-msg)
```

**Ab agar aap secret commit karne ki koshish karo:**
```bash
git add config.js
git commit -m "add config"
```
```
config.js:3:const awsKey = "AKIAIOSFODNN7EXAMPLE";

[ERROR] Matched one or more prohibited patterns

Possible mitigations:
- Mark false positives as allowed using: git config --add secrets.allowed ...
- Add the output to .gitignore
```
> Commit **block** ho gaya! Secret save ho gaya. 🎉

## Layer 3 — GitHub Secret Scanning (platform-level)

GitHub **automatically** aapke pushed code mein known secret patterns dhoondta hai (AWS, Stripe, Google, etc.).

- **Public repos:** free, auto-on.
- **Private repos:** GitHub Advanced Security (paid) — repo → Settings → **Code security** → "Secret scanning" enable.
- **Push protection:** agar enabled hai, to GitHub secret wala push hi **reject** kar deta hai.

Leak detect hone pe repo → **Security** tab → "Secret scanning alerts" mein dikhta hai.

## 🔥 Agar secret LEAK ho jaye — kya karein?

> **Sabse important rule: `git rm` / history clean karna PEHLA step NAHI hai. PEHLE ROTATE KARO.**

**Kyun?** Jis second woh key public hui, maan lo chori ho gayi. History se hatane se purani key invalid nahi hoti — attacker ke paas copy hai.

**Correct order:**

1. **ROTATE / REVOKE first** 🔄
   - AWS key → AWS console mein woh key **deactivate + delete**, nayi banao.
   - GitHub PAT → Settings → token **Revoke**.
   - DB password → turant badlo.
   > Yeh step sabse pehle. Ab purani key bekaar hai, leak ka khatra khatam.

2. **History clean karo** (ab, taaki dubara expose na ho):
   ```bash
   # Modern tool (recommended)
   git filter-repo --path config.js --invert-paths
   # ya BFG Repo-Cleaner
   bfg --delete-files config.js
   ```

3. **Force push** cleaned history (team ko batao!):
   ```bash
   git push origin --force --all
   ```

4. **Prevention lagao** — `.gitignore`, `git-secrets`, push protection.

> **Yaad rakho:** Secret jis second commit/push hua, use **compromised maano**. History clean karna cleanup hai — asli bachaav **rotation** hai.

---

# PART 5 — Signed Commits ✍️ (Verified badge)

## Problem

Git mein `user.name` aur `user.email` **koi bhi set kar sakta hai.** Main `git config user.name "Linus Torvalds"` likh ke commit kar sakta hoon — Git rokega nahi! Matlab commit author **fake** ho sakta hai.

## Solution — Signed commits

Signed commit ek **digital signature** lagata hai jo prove karta hai: "Yeh commit sach mein mainE banaya." GitHub pe green **"Verified"** badge dikhta hai.

Do tarike: **GPG** (traditional) ya **SSH key** (easy, aapki already-bani key reuse).

## Option A — SSH signing (aasaan, recommended beginners ke liye)

```bash
# 1. Git ko batao SSH se sign karna hai
git config --global gpg.format ssh

# 2. Kaunsi key se sign karna hai (apni public key path)
git config --global user.signingkey ~/.ssh/id_ed25519.pub

# 3. Har commit auto-sign ho
git config --global commit.gpgsign true
```

**GitHub ko signing key batao:**
GitHub → Settings → **SSH and GPG keys** → **New SSH key** → Key type: **Signing Key** → wahi public key paste karo.

## Option B — GPG signing (traditional)

```bash
# GPG key banao
gpg --full-generate-key

# Key ID nikaalo
gpg --list-secret-keys --keyid-format=long
# sec   ed25519/ABCD1234EXAMPLE 2026-12-29 [SC]

# Git ko key batao
git config --global user.signingkey ABCD1234EXAMPLE
git config --global commit.gpgsign true

# Public GPG key export karke GitHub pe add karo (GPG key type)
gpg --armor --export ABCD1234EXAMPLE
```

## Signed commit banana

```
COMMAND:            git commit -S -m "Add contact form"
PURPOSE:            Ek commit banata hai jo digitally signed ho.
WHY:                Prove karne ke liye ki commit genuinely aapka hai.
```

```bash
git commit -S -m "Add contact form"
```
> `commit.gpgsign true` set hai to `-S` ki zaroorat nahi — har commit auto-signed hoga.

**Verify karo:**
```bash
git log --show-signature -1
```
```
commit a1b2c3dILLUSTRATIVE (HEAD -> main)
gpg: Good signature from "Your Name <your-email@example.com>"
Author: Your Name <your-email@example.com>
Date:   Mon Dec 29 10:00:00 2026 +0530

    Add contact form
```

**GitHub pe:** commit ke paas green **"Verified"** badge dikhega. 🟢

**COMMON MISTAKES:**
- SSH signing key ko "Authentication key" ke roop mein add karna. Signing ke liye **"Signing Key"** type chaahiye (same key, dono baar add kar sakte ho).
- GPG mein: `gpg failed to sign the data` → terminal mein GPG_TTY set karo: `export GPG_TTY=$(tty)`.

---

# PART 6 — Safe Force Pushing ⚠️

> **WARNING:** Force push **destructive** hai — doosron ke commits mita sakta hai. Pehle samjho, phir use karo.

## `--force` vs `--force-with-lease`

```
COMMAND:            git push --force-with-lease
PURPOSE:            Force push, par SIRF tab jab remote wahi ho jo aapne last dekha tha.
WHY:                Taaki doosre ka naya kaam galti se overwrite na ho jaye.
```

### Analogy

Socho ek shared whiteboard hai (remote branch).

- **`--force`** = aankh band karke poora whiteboard mita ke apna likh dena. Agar beech mein kisi aur ne kuch likha tha → **gaya.** ❌
- **`--force-with-lease`** = "Maine whiteboard aise dekha tha. Agar ab bhi waisa hi hai to overwrite karo; agar kisi ne change kiya hai to RUKO aur batao." ✅

### Kaise alag hain

| | `--force` | `--force-with-lease` |
|---|-----------|----------------------|
| Remote check karta hai? | ❌ Nahi | ✅ Haan — compare with your last-known |
| Teammate ka naya commit overwrite? | Haan, chup-chaap | Nahi — reject kar dega |
| Safe? | Dangerous | Safer |

### PRACTICAL DEMO — kab chahiye?

Maan lo aapne rebase kiya (history badal gayi), ab normal push reject hota hai:
```bash
git push origin feature/contact-form
```
```
! [rejected]        feature/contact-form -> feature/contact-form (non-fast-forward)
error: failed to push some refs ...
hint: Updates were rejected because the tip of your current branch is behind...
```

**Safe fix:**
```bash
git push --force-with-lease origin feature/contact-form
```

**EXPECTED OUTPUT (success):**
```
+ a1b2c3d...e4f5g6h feature/contact-form -> feature/contact-form (forced update)
```

**Agar teammate ne beech mein push kiya tha:**
```
! [rejected]  feature/contact-form -> feature/contact-form (stale info)
error: failed to push some refs...
```
> **Lease ne bacha liya!** Pehle `git fetch` karo, teammate ka kaam dekho, phir decide karo.

### VARIATIONS
| Command | Matlab |
|---------|--------|
| `git push --force` | Blind overwrite (avoid) |
| `git push --force-with-lease` | Safe — remote matches expected |
| `git push --force-with-lease=branch:sha` | Exact SHA expect karo (most precise) |

### BEST PRACTICES
- **Shared branches (`main`, `develop`) par force push KABHI nahi.** (Branch protection se block karo — Part 7)
- Apni **personal feature branch** par, rebase ke baad, `--force-with-lease` theek hai.
- Team ko bata do jab force push karo.

### TROUBLESHOOTING
- Accidentally kuch mit gaya? `git reflog` se recover karo:
  ```bash
  git reflog
  git reset --hard HEAD@{2}
  ```

---

# PART 7 — Branch Protection Rules 🛡️

## Problem
Koi bhi galti se `main` pe direct push kar sakta hai, ya force push se history mita sakta hai, ya bina review ke merge kar sakta hai.

## Solution
**Branch protection rules** important branches (jaise `main`) par taala lagate hain.

**Setup:** Repo → **Settings** → **Branches** → **Add branch protection rule**

**Branch name pattern:** `main`

**Common rules (checkboxes):**
| Rule | Kya karta hai |
|------|---------------|
| ✅ Require a pull request before merging | Direct push band; sab PR se |
| ✅ Require approvals (e.g. 1-2) | Merge se pehle review chahiye |
| ✅ Require status checks to pass | CI (tests) pass hone chahiye tabhi merge |
| ✅ Require signed commits | Sirf Verified commits allow |
| ✅ Require conversation resolution | Saare review comments resolve hone chahiye |
| ✅ Do not allow force pushes | `main` pe force push block |
| ✅ Do not allow deletions | Branch delete nahi ho sakti |
| ✅ Include administrators | Admins bhi rules follow karein |

**Result:** `main` ab locked hai. Direct push karne pe:
```bash
git push origin main
```
```
remote: error: GH006: Protected branch update failed for refs/heads/main.
remote: error: Changes must be made through a pull request.
! [remote rejected] main -> main (protected branch hook declined)
```
> Protection kaam kar gaya — sab kuch PR + review se hoga. ✅

---

# PART 8 — GitHub Rulesets (modern, flexible) 📋

**Rulesets** branch protection ka **naya, zyada powerful** version hai (2023+).

| | Branch Protection (purana) | Rulesets (naya) |
|---|---------------------------|-----------------|
| Multiple branches | Ek rule = ek pattern | Ek ruleset = kai branches/tags |
| Tags protect? | ❌ | ✅ (tags bhi protect) |
| Layering | Overlap confusing | Multiple rulesets stack ho sakte |
| Status | Supported | **Recommended going forward** |
| Enforcement modes | On/off | **Active / Evaluate (test mode) / Disabled** |

**Setup:** Repo → **Settings** → **Rules** → **Rulesets** → **New ruleset** → **New branch ruleset**

**Example ruleset `protect-main`:**
- **Enforcement status:** Active
- **Target branches:** `main`, `release/*` (ek saath multiple!)
- **Rules:**
  - Require pull request (1 approval)
  - Require status checks: `ci-build`, `tests`
  - Require signed commits
  - Block force pushes
  - Restrict deletions

**Tag protection example (`protect-releases`):**
- Target: `Tags` → pattern `v*`
- Rule: Restrict creations/updates/deletions → sirf maintainers release tags bana sakein.

> **"Evaluate" mode** ka kamaal: ruleset ko **test** kar sakte ho bina enforce kiye — logs mein dikhta hai kya block hota, par actually block nahi hota. Confidence ke baad "Active" karo.

---

# 📝 PRACTICE PACK — Module 19

## A) 5 Multiple Choice Questions (MCQ)

**Q1.** SSH key pair mein se kaunsi key GitHub pe upload karni chahiye?
- a) `id_ed25519` (private)
- b) `id_ed25519.pub` (public)
- c) Dono
- d) Koi nahi

**Q2.** GitHub ne HTTPS pe account password se authentication kab band kiya, aur ab uski jagah kya use hota hai?
- a) Kabhi band nahi kiya
- b) August 2021; ab Personal Access Token
- c) 2015; ab OAuth only
- d) 2023; ab sirf SSH

**Q3.** Agar aapki AWS secret key galti se public repo mein commit ho jaye, SABSE PEHLA step kya hona chahiye?
- a) `git rm` se file delete karo
- b) History ko `git filter-repo` se clean karo
- c) Key ko turant **rotate/revoke** karo (deactivate + nayi banao)
- d) Repo ko private kar do

**Q4.** `git push --force-with-lease` `--force` se safe kyun hai?
- a) Yeh tez hai
- b) Yeh remote ko check karta hai aur agar kisi ne beech mein push kiya ho to reject kar deta hai
- c) Yeh commit sign karta hai
- d) Isme koi fark nahi

**Q5.** "Verified" badge kis cheez se milta hai?
- a) 2FA enable karne se
- b) Signed commit (GPG/SSH signing) se
- c) PAT use karne se
- d) Branch protection se

---

## B) 3 Command-Based Exercises

**E1.** Ek nayi `ed25519` SSH key banao apne email ke saath, use ssh-agent mein add karo, aur GitHub connection test karne ki exact command likho.

**E2.** `student-portfolio` repo ka remote HTTPS se SSH mein switch karne ki command likho, aur verify karne ki command.

**E3.** Apni Git config aise set karo ki har commit SSH key se auto-signed ho. (Teen `git config` commands likho.)

---

## C) 2 Debugging Questions

**D1.** Student `ssh -T git@github.com` chalata hai aur output aata hai:
```
git@github.com: Permission denied (publickey).
```
Do sambhav kaaran aur unke fix batao.

**D2.** Student rebase ke baad `git push origin feature/login` karta hai aur milta hai `! [rejected] ... (non-fast-forward)`. Woh `--force` use karne ja raha hai. Usse kaunsa safer command suggest karoge aur kyun?

---

## D) 1 Real-World Scenario

Aap ek team ke lead ho. Ek junior developer ne galti se `.env` file (jisme live database password tha) commit karke `main` pe push kar diya — repo **public** hai. Poora incident-response plan likho: step-by-step kya karoge (correct order mein), aur future mein yeh dubara na ho iske liye kaunse 3 safeguards lagaoge.

---

## E) 1 Practical Assignment

Apne asli `student-portfolio` repo pe (ya ek test repo pe):
1. Ek real ed25519 SSH key banao aur GitHub se connect karo (`ssh -T` success screenshot).
2. SSH commit signing setup karo aur ek signed commit karke GitHub pe "Verified" badge aata hua dikhao.
3. `main` branch pe ek ruleset lagao jo: PR require kare, 1 approval maange, aur force push block kare.
4. Ek short note likho (Hinglish) ki agar kal ko koi secret leak ho jaye to aap exactly kya karoge.

---

# ✅ ANSWER KEY — Module 19

## MCQ
- **Q1 → b.** Sirf public key (`.pub`) share hoti hai. Private key kabhi kisi ko nahi.
- **Q2 → b.** August 2021 se password auth band; ab PAT (ya SSH).
- **Q3 → c.** Pehle **rotate/revoke.** Jis second leak hui, key compromised maano. History clean karna baad ka cleanup hai — asli bachaav rotation.
- **Q4 → b.** `--force-with-lease` remote ko aapke last-known state se compare karta hai; kisi ne beech mein push kiya to reject karega. `--force` blind overwrite hai.
- **Q5 → b.** Signed commits (GPG ya SSH signing) + GitHub pe verified signing key = "Verified" badge.

## Exercises
**E1.**
```bash
ssh-keygen -t ed25519 -C "your-email@example.com"
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
ssh -T git@github.com
```

**E2.**
```bash
git remote set-url origin git@github.com:your-username/student-portfolio.git
git remote -v
```

**E3.**
```bash
git config --global gpg.format ssh
git config --global user.signingkey ~/.ssh/id_ed25519.pub
git config --global commit.gpgsign true
```

## Debugging
**D1.** Kaaran/fix:
1. **Public key GitHub pe add nahi hui** → `cat ~/.ssh/id_ed25519.pub` copy karke GitHub → Settings → SSH keys mein add karo.
2. **Key ssh-agent mein load nahi** → `ssh-add -l` check karo; khaali ho to `ssh-add ~/.ssh/id_ed25519`.
   (Teesra possible: galat key file / custom name — `ssh -T -i ~/.ssh/correct_key git@github.com`.)

**D2.** `git push --force-with-lease origin feature/login`. Kyun: agar teammate ne beech mein kuch push kiya hoga to lease use detect karke reject kar dega (data loss se bachao); `--force` chup-chaap overwrite kar deta.

## Scenario (model answer)
**Incident response (correct order):**
1. **Rotate first:** DB password turant badlo (DB admin se). Live credential ab bekaar ho — leak ka asli khatra khatam.
2. **Repo ko temporarily private** karo (further exposure rokne ke liye), ya access restrict.
3. **History clean:** `git filter-repo --path .env --invert-paths` (ya BFG), phir `git push --force --all` (team ko inform karke).
4. **GitHub secret scanning alert** check karo; agar provider token tha to woh bhi rotate.
5. **Logs check** karo — kya key already misuse hui (AWS/DB access logs).
6. **Postmortem** likho.

**3 safeguards:**
1. `.gitignore` mein `.env` + repo-wide `git-secrets` pre-commit hook.
2. GitHub **secret scanning + push protection** enable.
3. Branch protection/ruleset on `main` (PR + review required) taaki bina review kuch na jaye; secrets ko environment variables / secrets manager mein rakho, repo mein nahi.

## Assignment
Self-check rubric: (1) `ssh -T` "successfully authenticated" dikhe. (2) Commit pe GitHub "Verified" badge. (3) `main` pe direct push `GH006 protected branch` se block ho. (4) Note mein "rotate first" clearly likha ho.

---

> **Next:** [Module 20 — Real-World Project Simulation (Capstone)](./module-20-real-world-project.md) — ab poori team ke saath sab kuch ek saath use karenge! 🚀
