# MODULE 20 — Real-World Project Simulation (CAPSTONE) 🎓🚀

> **Level 5 — Industry Workflows & CI/CD**
> Language: Simple Hinglish | Framework: [TEACHING-FRAMEWORK.md](../TEACHING-FRAMEWORK.md)
> Project: `student-portfolio`

---

## Is module ka maqsad

Ab tak aapne Module 1–19 mein alag-alag Git skills seekhe. **Ab sab ek saath use honge** — exactly jaise ek asli software company mein hota hai.

Hum ek **4-developer team** ko simulate karenge jo `student-portfolio` web app bana rahi hai. Aap har developer ke **exact git commands sequence mein** dekhoge, aur har stage pe **repo ka state** bhi.

> **Yeh module ek STORY ki tarah padho.** Sprint-by-sprint, din-by-din. Har command ke saath yeh samjho ki *kyun* woh command us waqt chalayi gayi.

### Note on outputs
- Saare SHA values (`a1b2c3d`, etc.) **illustrative** hain — samajhne ke liye, asli nahi.
- Credentials hamesha placeholder: `your-username`, `ghp_xxxx`.

---

## 👥 The Team

| Developer | Role | GitHub handle | Kaam |
|-----------|------|---------------|------|
| **Aarav** | Tech Lead / Maintainer | `@aarav-lead` | Repo setup, reviews, releases, merges |
| **Priya** | Frontend Developer | `@priya-fe` | Homepage + Projects section (UI) |
| **Rohan** | Backend Developer | `@rohan-be` | Contact form backend + API |
| **Sana** | QA / DevOps | `@sana-qa` | CI/CD pipeline, tests, hotfixes |

### Tech setup
- **Repo:** `github.com/acme-corp/student-portfolio`
- **Branching strategy:** GitHub Flow (feature branches → PR → review → merge to `main`)
- **Protection:** `main` locked (PR + 1 approval + CI pass required — Module 19 se!)
- **CI/CD:** GitHub Actions (Module 18 se)

### Repo state kaise padhein (legend)
```
main      ●────●              <- stable branch
           \
feat/x      ●────●            <- feature branch
```

---

# 🏁 SPRINT 0 — Project Setup (Day 1)

## Aarav (Tech Lead) repo initialize karta hai

```bash
# Local project banao
mkdir student-portfolio && cd student-portfolio
git init
git branch -M main

# README + gitignore
echo "# Student Portfolio" > README.md
printf "node_modules/\n.env\n*.log\n" > .gitignore

git add .
git commit -m "chore: initial project setup with README and gitignore"
```
**OUTPUT (illustrative):**
```
[main (root-commit) a1b2c3d] chore: initial project setup with README and gitignore
 2 files changed, 4 insertions(+)
 create mode 100644 .gitignore
 create mode 100644 README.md
```

**GitHub pe push + remote add (SSH — Module 19):**
```bash
git remote add origin git@github.com:acme-corp/student-portfolio.git
git push -u origin main
```

**Branch protection ruleset lagao (`main`):**
GitHub → Settings → Rules → New ruleset `protect-main`:
- Require pull request (1 approval)
- Require status check: `ci`
- Block force pushes, block deletions

### 📦 Repo state — end of Sprint 0
```
main   ● a1b2c3d  (initial setup)   [PROTECTED 🔒]
```

Team sabko bulao:
```bash
# Har developer apni machine pe:
git clone git@github.com:acme-corp/student-portfolio.git
cd student-portfolio
```

---

# 🏃 SPRINT 1 — Feature Development (Day 2–4)

Teeno developers **parallel** apni feature branch pe kaam karte hain. **Golden rule:** hamesha latest `main` se branch nikaalo.

## 👩 Priya — Homepage UI (`feature/homepage`)

**Day 2:**
```bash
# Latest main lo, phir branch banao
git switch main
git pull origin main
git switch -c feature/homepage
```
```
Switched to a new branch 'feature/homepage'
```
```bash
# Kaam karo
echo "<h1>My Portfolio</h1>" > index.html
git add index.html
git commit -m "feat: add homepage heading"
```
```
[feature/homepage b2c3d4e] feat: add homepage heading
 1 file changed, 1 insertion(+)
```

**Day 3 — aur kaam:**
```bash
echo "<p>Welcome to my portfolio</p>" >> index.html
echo "body { font-family: sans-serif; }" > style.css
git add .
git commit -m "feat: add welcome text and basic styling"
git push -u origin feature/homepage
```
```
[feature/homepage c3d4e5f] feat: add welcome text and basic styling
 2 files changed, 2 insertions(+)
...
 * [new branch]      feature/homepage -> feature/homepage
```

## 👨 Rohan — Contact form backend (`feature/contact-api`)

**Day 2:**
```bash
git switch main
git pull origin main
git switch -c feature/contact-api

echo "// POST /api/contact handler" > contact-api.js
git add contact-api.js
git commit -m "feat: add contact API endpoint skeleton"
git push -u origin feature/contact-api
```
```
[feature/contact-api d4e5f6g] feat: add contact API endpoint skeleton
 1 file changed, 1 insertion(+)
```

## 👩 Sana — CI pipeline (`feature/ci-pipeline`)

**Day 2 — GitHub Actions workflow (Module 18):**
```bash
git switch main
git pull origin main
git switch -c feature/ci-pipeline
mkdir -p .github/workflows
```

`.github/workflows/ci.yml`:
```yaml
name: CI
on:
  pull_request:
    branches: [ main ]
  push:
    branches: [ main ]
jobs:
  build-and-test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Set up Node
        uses: actions/setup-node@v4
        with:
          node-version: '20'
      - name: Install deps
        run: npm ci || echo "no package.json yet"
      - name: Run tests
        run: echo "Running tests... ✓ all passed"
```
```bash
git add .github/workflows/ci.yml
git commit -m "ci: add GitHub Actions build-and-test pipeline"
git push -u origin feature/ci-pipeline
```

### 📦 Repo state — mid Sprint 1
```
main            ● a1b2c3d                       [🔒]
                 ├──────────────┬──────────────┐
feature/homepage ● b2c3d4e ● c3d4e5f            (Priya)
feature/contact-api ● d4e5f6g                   (Rohan)
feature/ci-pipeline ● e5f6g7h                   (Sana)
```

---

# 🔀 SPRINT 1 — Pull Requests & Code Review (Day 4)

## Sana ki CI PR pehle merge hoti hai (foundation chahiye)

Sana GitHub pe PR kholti hai:
> **PR #1:** `feature/ci-pipeline` → `main`
> Title: "ci: add build-and-test pipeline"

```bash
# CLI se bhi PR khul sakta hai (GitHub CLI)
gh pr create --base main --head feature/ci-pipeline \
  --title "ci: add build-and-test pipeline" \
  --body "Adds GitHub Actions CI. Runs on every PR to main."
```
```
Creating pull request for feature/ci-pipeline into main in acme-corp/student-portfolio
https://github.com/acme-corp/student-portfolio/pull/1
```

**Aarav (reviewer) review karta hai** → Approve → CI green ✅ → Merge:
```bash
gh pr merge 1 --squash --delete-branch
```
```
✓ Squashed and merged pull request #1
✓ Deleted branch feature/ci-pipeline
```

### 📦 Repo state
```
main   ● a1b2c3d ── ● f6g7h8i  (CI pipeline merged)  [🔒]
```

> **Ab se har PR pe CI chalega.** Priya aur Rohan ki PRs pe tests dikhenge.

## Priya ki Homepage PR (#2)

```bash
gh pr create --base main --head feature/homepage \
  --title "feat: homepage UI" --body "Adds homepage heading, text, styling."
```

**Code review flow (asli jaisa):**
- Aarav comment karta hai: *"`<html>`/`<head>` structure missing hai — semantic HTML add karo."*
- Priya fix karti hai:
  ```bash
  git switch feature/homepage
  # index.html proper structure ke saath update
  git add index.html
  git commit -m "fix: add semantic HTML structure (review feedback)"
  git push
  ```
- CI dubara chalta hai → green ✅
- Aarav → **Approve** → Merge:
  ```bash
  gh pr merge 2 --squash --delete-branch
  ```

### 📦 Repo state
```
main   ● a1b2c3d ── ● f6g7h8i ── ● g7h8i9j  (homepage merged)  [🔒]
```

---

# 💥 SPRINT 1 — Merge Conflict & Resolution (Day 5)

**Yeh sabse important real-world scenario hai.** Rohan ki `feature/contact-api` branch purani ho gayi hai — Priya ka homepage already `main` mein merge ho chuka. Rohan ne bhi apni branch mein `index.html` chheda tha (contact form link add karne ke liye). **Conflict!**

## Rohan apni branch update karta hai

```bash
git switch feature/contact-api

# Latest main lao
git fetch origin
git merge origin/main
```

**OUTPUT — CONFLICT! 💥**
```
Auto-merging index.html
CONFLICT (content): Merge conflict in index.html
Automatic merge failed; fix conflicts and then commit the result.
```

**Status check:**
```bash
git status
```
```
On branch feature/contact-api
You have unmerged paths.
  (fix conflicts and run "git commit")

Unmerged paths:
  (use "git add <file>..." to mark resolution)
        both modified:   index.html
```

## Conflict dekho

`index.html` kholo:
```html
<body>
<<<<<<< HEAD
  <h1>My Portfolio</h1>
  <p>Welcome to my portfolio</p>
=======
  <h1>Student Portfolio</h1>
  <a href="/contact">Contact Me</a>
>>>>>>> origin/main
</body>
```

**Markers ka matlab:**
| Marker | Matlab |
|--------|--------|
| `<<<<<<< HEAD` | Yahan se aapki (Rohan ki branch) wali versions |
| `=======` | Separator |
| `>>>>>>> origin/main` | Yahan tak main (Priya) wali version |

## Resolve karo (dono ka best rakho)

Rohan Priya se baat karta hai, phir markers hatake final version banata hai:
```html
<body>
  <h1>Student Portfolio</h1>
  <p>Welcome to my portfolio</p>
  <a href="/contact">Contact Me</a>
</body>
```

**Mark resolved + commit:**
```bash
git add index.html
git status
```
```
All conflicts fixed but you are still merging.
  (use "git commit" to conclude merge)
```
```bash
git commit -m "merge: resolve index.html conflict (keep homepage + contact link)"
```
```
[feature/contact-api h8i9j0k] merge: resolve index.html conflict (keep homepage + contact link)
```

> **Agar ghabra jao:** `git merge --abort` sab wapas kar deta hai, phir se shuru. Kabhi randomly markers mat delete karo — dono sides samjho.

```bash
git push
```

## Rohan ki PR (#3) merge

```bash
gh pr create --base main --head feature/contact-api \
  --title "feat: contact API + contact link" \
  --body "Adds contact endpoint. Resolved conflict with homepage."
# review + approve + CI green
gh pr merge 3 --squash --delete-branch
```

### 📦 Repo state — end of Sprint 1
```
main   ● a1b2c3d ── ● f6g7h8i ── ● g7h8i9j ── ● i9j0k1l   [🔒]
                       (CI)        (homepage)    (contact)
```
Sab features `main` mein. CI har PR pe pass. 🎉

---

# 🚀 SPRINT 2 — Release v1.0.0 (Day 6)

Pehla stable version ready hai. Aarav (maintainer) release karta hai.

```bash
git switch main
git pull origin main

# Annotated tag (recommended — message + author + date store hota hai)
git tag -a v1.0.0 -m "Release v1.0.0 - homepage, contact form, CI"

# Tag ko GitHub pe push karo (tags normal push se nahi jaate!)
git push origin v1.0.0
```
```
 * [new tag]         v1.0.0 -> v1.0.0
```

**Verify:**
```bash
git tag
```
```
v1.0.0
```
```bash
git show v1.0.0
```
```
tag v1.0.0
Tagger: Aarav <aarav@acme-corp.com>
Date:   Sat Dec 20 2026

Release v1.0.0 - homepage, contact form, CI

commit i9j0k1lILLUSTRATIVE (HEAD -> main, tag: v1.0.0)
...
```

> **Annotated (`-a`) vs lightweight tag:** Annotated tag mein tagger, date, message, aur signing hoti hai — **releases ke liye yahi use karo.** Lightweight (`git tag v1.0.0` bina `-a`) sirf ek bookmark hai.

**GitHub Release banao:**
```bash
gh release create v1.0.0 --title "v1.0.0" \
  --notes "First stable release: homepage, contact form, CI pipeline."
```
```
https://github.com/acme-corp/student-portfolio/releases/tag/v1.0.0
```

### 📦 Repo state
```
main   ●──●──●──● i9j0k1l   [🔒]  <── tag: v1.0.0 🏷️
```

---

# 🔥 SPRINT 2 — HOTFIX Workflow (Day 7) — PRODUCTION BUG!

**Panic!** v1.0.0 live hai, aur users report karte hain: **contact form submit karne pe page crash ho raha hai** (`contact-api.js` mein typo — ek missing semicolon / wrong variable). Yeh ABHI fix hona chahiye — agle feature ka wait nahi kar sakte.

> **Hotfix workflow:** `main` se seedha ek chhoti branch nikaalo, sirf bug fix karo, naya patch version tag karo (v1.0.0 → v1.0.1), merge back.

## Sana (DevOps) hotfix sambhalti hai

```bash
# 1. Latest main se hotfix branch
git switch main
git pull origin main
git switch -c hotfix/contact-crash
```
```
Switched to a new branch 'hotfix/contact-crash'
```

```bash
# 2. Sirf bug fix karo (minimal change!)
# contact-api.js mein typo theek karo
git add contact-api.js
git commit -m "fix: correct variable name in contact handler (prod crash)"
```
```
[hotfix/contact-crash j0k1l2m] fix: correct variable name in contact handler (prod crash)
 1 file changed, 1 insertion(+), 1 deletion(-)
```

```bash
# 3. Push + fast-track PR
git push -u origin hotfix/contact-crash
gh pr create --base main --head hotfix/contact-crash \
  --title "HOTFIX: contact form crash" \
  --body "Critical: fixes prod crash on contact submit. Needs urgent review."
```

**Fast-track review:** Aarav turant review karta hai → CI green ✅ → merge:
```bash
gh pr merge --squash --delete-branch
```

## Naya patch version tag karo (v1.0.1)

```bash
git switch main
git pull origin main
git tag -a v1.0.1 -m "Hotfix v1.0.1 - fix contact form crash"
git push origin v1.0.1
gh release create v1.0.1 --title "v1.0.1 (hotfix)" \
  --notes "Fixes production crash on contact form submission."
```
```
 * [new tag]         v1.0.1 -> v1.0.1
```

> **Version numbers (Semantic Versioning):** `MAJOR.MINOR.PATCH`
> - `v1.0.0` → `v1.0.1`: sirf **PATCH** badha (bug fix, no new features). ✅ Hotfix ke liye perfect.
> - Naya feature add hota to `v1.1.0` (MINOR).
> - Breaking change hota to `v2.0.0` (MAJOR).

### 📦 Repo state — end of Sprint 2
```
main   ●──●──●──● i9j0k1l ──────● k1l2m3n   [🔒]
                  🏷️ v1.0.0       🏷️ v1.0.1 (hotfix)
```

> **Note:** Is simple GitHub-Flow setup mein hotfix seedha `main` se nikla aur `main` mein hi wapas gaya — isliye "merge back" automatic ho gaya. Agar team `main` + alag `develop`/`release` branches use karti (Git Flow), to hotfix ko **dono** branches mein merge karna padta, taaki fix agli release mein bhi rahe. Yeh "merge back to all long-lived branches" step production teams ka standard hai.

---

# 🎯 Poore Course ka Connection (sab yahan juda)

| Module | Is capstone mein kahan use hua |
|--------|-------------------------------|
| M4 `init` | Aarav ne repo banaya |
| M5–6 `add`/`commit` | Har developer ke commits |
| M7 `.gitignore` | `node_modules`, `.env` ignore |
| M8 `switch -c` | Har feature branch |
| M9 merge + **conflict** | Rohan ka index.html conflict resolution |
| M10–11 remote `push`/`pull`/`clone` | Team collaboration |
| M15 `tag` | v1.0.0, v1.0.1 releases |
| M17 Team Collaboration | GitHub Flow, PRs, reviews |
| M18 GitHub Actions | `ci.yml` pipeline |
| M19 Security | SSH remote, branch protection ruleset, signed commits |

**Yeh poora flow = ek asli software company ka ek hafta.** 🏢

---

# 📝 PRACTICE PACK — Module 20

## A) 5 Multiple Choice Questions (MCQ)

**Q1.** GitHub Flow mein naya feature banane se pehle sahi order kya hai?
- a) `git switch -c feature/x` phir `git pull`
- b) `git switch main` → `git pull origin main` → `git switch -c feature/x`
- c) Seedha `main` pe kaam karo
- d) `git clone` har baar

**Q2.** Merge conflict ke baad conflict ko resolved mark karne ke liye kaunsi command?
- a) `git resolve`
- b) `git commit --fix`
- c) `git add <file>` (phir `git commit`)
- d) `git merge --done`

**Q3.** Release v1.0.0 ke liye kaunsa tag best hai?
- a) `git tag v1.0.0` (lightweight)
- b) `git tag -a v1.0.0 -m "..."` (annotated)
- c) `git branch v1.0.0`
- d) `git commit --tag`

**Q4.** Production bug fix (hotfix) ke baad v1.0.0 se naya version kya hona chahiye?
- a) v2.0.0
- b) v1.1.0
- c) v1.0.1
- d) v0.9.9

**Q5.** Tag GitHub pe bhejne ke liye zaroori command (normal `git push` se tag nahi jaata)?
- a) `git push origin v1.0.0`
- b) `git tag --remote`
- c) `git upload v1.0.0`
- d) kuch nahi, auto jaata hai

---

## B) 3 Command-Based Exercises

**E1.** Aap ek naye developer ho. `main` se `feature/about-page` branch banane se lekar push karne tak ke saare commands sequence mein likho (latest main lena mat bhoolna).

**E2.** Aapki feature branch purani ho gayi (main aage badh gaya). Use latest `main` se update karke, agar conflict aaye to resolve karne tak ke commands likho.

**E3.** `main` ke current state pe `v2.0.0` annotated tag banao, GitHub pe push karo, aur ek GitHub release banao (gh CLI se).

---

## C) 2 Debugging Questions

**D1.** Rohan `git push origin v1.0.0` bhool gaya aur sirf `git push` kiya. GitHub pe tag nahi dikh raha jabki local pe `git tag` mein dikhta hai. Problem aur fix batao.

**D2.** Sana merge conflict ke beech mein ghabra gayi aur `<<<<<<<`, `=======`, `>>>>>>>` markers ek file mein galti se chhod diye, phir `git add` + `git commit` kar diya. Ab build fail ho raha hai. Kya hua, aur usse recover kaise karna chahiye?

---

## D) 1 Real-World Scenario

Aapki team (4 devs) Friday evening ko v2.0.0 release karne wali thi, tabhi production (v1.x) mein ek critical security bug report hota hai. Ek saath do cheezein chal rahi hain: (a) naye feature branches jo abhi merge nahi hue, (b) yeh urgent hotfix. Step-by-step batao: aap hotfix kaise handle karoge bina pending features ko disturb kiye, kaunsi branch se shuru karoge, kaunsa version number doge, aur team ko kaise coordinate karoge. (Branch diagram bhi banao.)

---

## E) 🎓 CAPSTONE ASSIGNMENT (khud karo — final project)

> Yeh poore course ka **final project** hai. Ek asli GitHub repo pe karo.

**Project: "Mini Team Portfolio" — akele hi poori team simulate karo.**

Aap `your-username/portfolio-capstone` naam ki ek repo banao aur **neeche saari cheezein** karke dikhao (GitHub links + screenshots submit karo):

1. **Setup:** Repo init karo, README + `.gitignore`, SSH remote se push, `main` pe branch protection/ruleset lagao (PR + 1 approval + CI required).
2. **CI:** Ek GitHub Actions `ci.yml` jo har PR pe chale (build/test step).
3. **3 feature branches** banao (jaise alag developers): e.g. `feature/home`, `feature/projects`, `feature/contact`. Har ek pe meaningful commits karo.
4. **PRs + review:** Har feature ki ek PR kholo, kam se kam ek PR pe review comment + fix commit dikhao, phir CI pass hone ke baad merge karo.
5. **Merge conflict:** Jaan-boojh kar do branches mein same file (e.g. `index.html`) edit karo taaki conflict aaye, phir use properly resolve karke commit karo. (Conflict + resolution ka screenshot/commit dikhao.)
6. **Signed commits:** Kam se kam ek "Verified" signed commit (Module 19).
7. **Release:** `v1.0.0` annotated tag + GitHub Release banao.
8. **Hotfix:** Ek bug introduce karo (ya maan lo), `hotfix/...` branch se fix karo, `v1.0.1` tag + release banao.
9. **Writeup (Hinglish):** Ek `JOURNEY.md` likho jisme har step ka chhota explanation + screenshots ho, aur end mein batao "course se kaunsa module kahan use hua."

**Submission:** Repo public link + `JOURNEY.md`.

---

# ✅ ANSWER KEY — Module 20

## MCQ
- **Q1 → b.** Hamesha pehle `main` pe jao, latest `pull` karo, phir branch banao — taaki aapki branch latest base se start ho (kam conflicts).
- **Q2 → c.** Conflict fix karne ke baad `git add <file>` se resolved mark karo, phir `git commit` se merge conclude karo.
- **Q3 → b.** Annotated tag (`-a -m`) — tagger, date, message store karta hai; releases ke liye standard.
- **Q4 → c.** v1.0.1 — sirf bug fix = PATCH badhta hai (SemVer: MAJOR.MINOR.PATCH).
- **Q5 → a.** Tags alag se push karne padte: `git push origin v1.0.0` (ya `git push --tags`).

## Exercises
**E1.**
```bash
git switch main
git pull origin main
git switch -c feature/about-page
# ...kaam + files...
git add .
git commit -m "feat: add about page"
git push -u origin feature/about-page
```

**E2.**
```bash
git switch feature/my-branch
git fetch origin
git merge origin/main
# agar CONFLICT aaye:
#   file(s) edit karke markers hatao, final version banao
git add <conflicted-file>
git commit        # merge conclude (ya commit -m "merge: resolve conflict")
git push
# (alternative update strategy: git rebase origin/main, phir --force-with-lease push)
```

**E3.**
```bash
git switch main
git pull origin main
git tag -a v2.0.0 -m "Release v2.0.0"
git push origin v2.0.0
gh release create v2.0.0 --title "v2.0.0" --notes "Major release."
```

## Debugging
**D1.** **Problem:** Normal `git push` sirf commits bhejta hai, tags nahi. **Fix:** `git push origin v1.0.0` (specific tag) ya `git push --tags` (saare tags). GitHub pe ab tag + usse release ban sakta.

**D2.** **Kya hua:** Conflict markers code ke andar reh gaye — ab woh invalid syntax hai, isliye build fail. **Recovery:**
```bash
# Option 1: galat commit undo karke dubara theek se karo
git revert <bad-commit-sha>        # safe (public history)
# ya agar abhi push nahi hua:
git reset --soft HEAD~1            # commit undo, changes staged rahenge
# phir file kholo, teeno markers (<<<<<<<, =======, >>>>>>>) hatao,
# final sahi content rakho:
git add index.html
git commit -m "fix: remove leftover conflict markers"
```
Sabak: resolve ke baad hamesha `git diff` / file check karo markers ke liye; CI bhi pakad leta hai.

## Scenario (model answer)
**Approach:**
1. **Pending features ko haath mat lagao** — woh apni feature branches pe safe hain, unmerged. Hotfix unse independent hai.
2. **Hotfix `main` (ya production release tag) se nikaalo**, kyunki wahi live code hai, na ki adhure feature branches se:
   ```bash
   git switch main
   git pull origin main
   git switch -c hotfix/security-patch
   ```
3. **Minimal fix** karo (sirf security bug, koi extra change nahi), commit, push, fast-track PR → review → CI → merge to `main`.
4. **Version:** Agar live v1.4.2 tha to **v1.4.3** (PATCH). v2.0.0 (naya release) alag se baad mein jaayega.
5. **Deploy** hotfix turant. Phir v2.0.0 waali feature branches ko latest `main` (jisme hotfix hai) se update/rebase karo taaki fix v2.0.0 mein bhi rahe.
6. **Team coordination:** channel pe announce — "main pe hotfix merged, sab apni feature branch ko `git fetch` + `merge origin/main` karo."

**Branch diagram:**
```
main   ●────●────●  (v1.4.2) ──────● (v1.4.3 hotfix)
                   \                 (feature branches isko merge karenge)
feature/x           ●──●  (abhi unmerged, safe)
feature/y           ●──●──● (abhi unmerged, safe)
```

## Capstone Assignment — grading rubric (self-check)
| Criteria | ✓ |
|----------|---|
| Repo setup + protected `main` + CI runs on PR | ☐ |
| 3 feature branches with meaningful commits | ☐ |
| PRs with at least one review comment + fix | ☐ |
| Real merge conflict resolved (shown) | ☐ |
| At least one "Verified" signed commit | ☐ |
| v1.0.0 annotated tag + release | ☐ |
| Hotfix branch + v1.0.1 tag + release | ☐ |
| `JOURNEY.md` writeup mapping course modules | ☐ |

> **Course grading (syllabus se):** capstone poore grade ka **35%** hai — isko seriously karo. Yeh aapka portfolio piece bhi ban jaayega jo interviews mein dikha sakte ho! 💼

---

# 🎉 BADHAI HO — Course Complete!

Aap ab **industry-ready Git & GitHub developer** ho. Aapne seekha:
- Git fundamentals se lekar internals tak
- Daily workflow, branching, merging
- Advanced: rebase, stash, cherry-pick, bisect, reflog
- Team collaboration, CI/CD, security
- Aur ek asli team project simulate karke sab kuch jod diya 🧩

**Aage kya?** Apne real projects GitHub pe daalo, open-source mein contribute karo, aur yeh knowledge roz use karo — Git muscle memory se aata hai. Keep committing! 🚀

> **Back to:** [Module 19 — Git Security](./module-19-git-security.md) | [Roadmap & Syllabus](../00-roadmap-syllabus.md)
