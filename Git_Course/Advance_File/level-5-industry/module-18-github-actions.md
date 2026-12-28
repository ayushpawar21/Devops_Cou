# Module 18 — GitHub Actions (CI/CD)

> **Level 5 — Industry Workflows & CI/CD**
> Module 17 mein humne PR aur team collaboration seekha. Lekin har baar manually test chalana, build karna, deploy karna — boring aur galti-prone hai. **GitHub Actions** se yeh sab **automatic** ho jaata hai: jaise hi koi push ya PR aaye, GitHub khud test chalata hai aur deploy karta hai. Yeh aaj har company mein use hoti hai — interview ka favourite topic.

---

## Is module mein kya seekhenge?

1. **CI/CD fundamentals** — CI kya, CD kya, kyun
2. **YAML basics** — Actions ki language
3. **Workflow file structure** — `.github/workflows/ci.yml`
4. **Jobs, Steps, Runners** — building blocks
5. **Events** — `on: push` / `pull_request`
6. **Automated testing** — code apne aap check
7. **GitHub Secrets** — passwords/keys safely use karna
8. **Deployment basics** — GitHub Pages par auto-deploy
9. **Complete working YAML files** — `student-portfolio` ke liye, har line ka explanation

---

## 18.0 — CI/CD Fundamentals

### CI = Continuous Integration
Har baar jab developer code push kare, usse **apne aap build + test** karo. Isse bugs jaldi pakde jaate hain — "mere laptop par to chal raha tha" waali problem khatam.

### CD = Continuous Delivery / Deployment
Test pass hone ke baad code ko **apne aap** staging ya production par bhej dena (deploy).
- **Continuous Delivery:** deploy ke liye *taiyaar*, par aakhri button insaan dabata hai.
- **Continuous Deployment:** poora automatic, insaan ka haath bhi nahi.

### Real-Life Analogy
Socho ek **factory assembly line**: jaise hi naya part aaya (push), machine khud check karti hai (test), paint karti hai (build), aur gaadi mein laga deti hai (deploy) — bina kisi aadmi ke. GitHub Actions aapki coding factory ki assembly line hai.

### Pipeline ka flow
```
 git push / PR
      |
      v
 [ GitHub Actions trigger hoti hai ]
      |
      v
 Checkout code -> Install -> Lint -> Test -> Build
      |                                          |
    (fail?) -> ❌ red cross, merge rok do        | (sab pass?)
                                                 v
                                          Deploy (GitHub Pages / server)
                                                 |
                                                 v
                                          ✅ Green check, live!
```

---

## 18.1 — YAML Basics (Actions ki zubaan)

Workflows **YAML** (`.yml`) mein likhte hain. YAML insaan ke padhne layak config language hai. 5 rules yaad rakho:

1. **Indentation = spaces** (TAB bilkul nahi!). Aam taur par 2 spaces.
2. **key: value** — colon ke baad ek space.
   ```yaml
   name: My Workflow
   ```
3. **List** — dash (`-`) se:
   ```yaml
   fruits:
     - apple
     - mango
   ```
4. **Nested (andar)** cheezein zyada indent:
   ```yaml
   job:
     name: build
     steps:
       - run: echo hello
   ```
5. **Comment** `#` se:
   ```yaml
   # yeh ek comment hai
   ```

> **Sabse badi galti:** TAB use karna ya indentation galat. YAML turant fail ho jaayega. Hamesha spaces.

---

## 18.2 — Workflow File Structure

- Workflow files is **exact folder** mein jaati hain: `.github/workflows/`
- Har file ek workflow = ek `.yml` file. Naam kuch bhi (`ci.yml`, `deploy.yml`).
- GitHub in files ko apne aap dhoondh kar chalata hai.

```
student-portfolio/
├── index.html
├── style.css
├── package.json
└── .github/
    └── workflows/
        ├── ci.yml         <- test/lint workflow
        └── deploy.yml     <- GitHub Pages deploy
```

### Workflow ke top-level parts
```yaml
name: ...      # workflow ka naam (GitHub UI mein dikhega)
on: ...        # EVENT — kab chale (push, pull_request, ...)
jobs: ...      # kaam ke groups (har job alag machine par)
```

---

## 18.3 — Core concepts: Events, Jobs, Steps, Runners

| Concept | Matlab | Analogy |
|---------|--------|---------|
| **Event** (`on:`) | workflow ko trigger karne waali ghatna (push, PR) | darwaaze ki ghanti |
| **Job** | ek machine par chalne waale steps ka group | ek kamra jahan kaam hota hai |
| **Step** | ek chhota kaam (command ya action) | ek task kamre mein |
| **Runner** | woh virtual machine (VM) jahan job chalti hai | kaam karne waala mazdoor/computer |
| **Action** | ready-made reusable step (e.g. `actions/checkout`) | plug-and-play tool |

- **Runner:** GitHub free Ubuntu/Windows/macOS VMs deta hai (`runs-on: ubuntu-latest`).
- **Jobs** default mein *parallel* (ek saath) chalti hain; `needs:` se ek doosre ka wait karwa sakte ho.
- **Steps** ek job ke andar *sequence* mein (ek ke baad ek) chalte hain.

### Events (`on:`) — common
```yaml
on:
  push:
    branches: [ main ]          # sirf main par push hone par
  pull_request:
    branches: [ main ]          # main ke against PR aane par
```
Aur bhi: `workflow_dispatch` (manual button), `schedule` (cron se time par), `release`.

---

## 18.4 — Complete Working Example #1: CI (Lint + Test) for student-portfolio

File: **`/student-portfolio/.github/workflows/ci.yml`**

Yeh workflow har push aur PR par chalti hai: code lati hai, Node install karti hai, dependencies lagati hai, HTML lint karti hai aur tests chalati hai.

```yaml
# .github/workflows/ci.yml
name: CI                                  # Workflow ka naam, Actions tab mein dikhega

on:                                       # EVENT: kab yeh workflow chale
  push:
    branches: [ main ]                    # main par push hone par
  pull_request:
    branches: [ main ]                    # main ke against PR par

jobs:                                     # Ek ya zyada jobs
  build-and-test:                         # Job ki ID (koi bhi naam)
    name: Lint and Test                   # Job ka display naam
    runs-on: ubuntu-latest                # RUNNER: latest Ubuntu VM par chalao

    steps:                                # Steps ek-ek karke chalenge
      - name: Checkout code               # Step 1: repo ka code VM par le aao
        uses: actions/checkout@v4         # ready-made action (v4 = latest stable)

      - name: Setup Node.js               # Step 2: Node.js install karo
        uses: actions/setup-node@v4
        with:                             # action ko extra input do
          node-version: '20'              # Node version 20
          cache: 'npm'                    # npm cache taaki agli baar tez ho

      - name: Install dependencies        # Step 3: package.json se packages lagao
        run: npm ci                       # 'npm ci' = clean, CI ke liye best

      - name: Run linter                  # Step 4: HTML/code quality check
        run: npm run lint                 # package.json ka "lint" script chalega

      - name: Run tests                   # Step 5: automated tests chalao
        run: npm test                     # package.json ka "test" script chalega
```

### Har line ka matlab (line-by-line)
- `name: CI` → workflow ka naam.
- `on:` → trigger events. Yahan `push` to `main` + `pull_request` to `main`.
- `branches: [ main ]` → sirf `main` branch se related push/PR.
- `jobs:` → saare jobs yahan.
- `build-and-test:` → ek job ki unique ID.
- `runs-on: ubuntu-latest` → GitHub ka Ubuntu VM (runner) use karo.
- `steps:` → is job ke andar ke kaam, upar se neeche.
- `uses: actions/checkout@v4` → aapka repo code runner par copy karta hai. **Yeh step hamesha pehla hona chahiye**, warna runner ke paas aapka code hi nahi hoga. `@v4` = version pin (zaroori — security + stability).
- `uses: actions/setup-node@v4` + `with: node-version: '20'` → Node.js 20 install.
- `cache: 'npm'` → dependencies cache, build tez.
- `run: npm ci` → `npm ci` lockfile se exact, clean install karta hai (`npm install` se tez + reliable CI ke liye).
- `run: npm run lint` → aapke `package.json` ka `lint` script (galat code, bad HTML pakadta hai).
- `run: npm test` → `test` script (automated tests).

### Isko chalne layak banane ke liye `package.json`
```json
{
  "name": "student-portfolio",
  "version": "1.0.0",
  "scripts": {
    "lint": "htmlhint index.html contact.html",
    "test": "echo \"No tests yet\" && exit 0"
  },
  "devDependencies": {
    "htmlhint": "^1.1.4"
  }
}
```
> `test` script abhi dummy hai (`exit 0` = pass). Jab asli tests likho (Jest etc.), isse replace karo. Yeh honesty important hai — fake pass mat dikhao, ya likho ki placeholder hai.

### EXPECTED OUTPUT (illustrative — GitHub Actions tab mein)
```
✓ Lint and Test
   ✓ Set up job
   ✓ Checkout code
   ✓ Setup Node.js
   ✓ Install dependencies        added 42 packages in 3s
   ✓ Run linter                  Scanned 2 files, no errors
   ✓ Run tests                   No tests yet
   ✓ Complete job
All checks have passed ✅
```
Agar lint fail hua to woh step ❌ ho jaayega, poori job red, aur PR par "Some checks were not successful" dikhega — merge rok sakte ho (branch protection se).

---

## 18.5 — GitHub Secrets (passwords/keys safely use karna)

Kabhi bhi API key, password, token **code mein likh kar push mat karo** — woh public ho sakta hai aur hack ho jaata hai. Inhe **GitHub Secrets** mein daalte hain.

### Secret add kaise karein (UI steps)
1. GitHub repo → **Settings**
2. Left sidebar → **Secrets and variables** → **Actions**
3. **"New repository secret"** button
4. **Name:** e.g. `DEPLOY_TOKEN` (capital + underscore convention)
5. **Secret:** asli value paste karo (ye kabhi dobara dikhega nahi — GitHub chhupa leta hai)
6. **Add secret**

### Workflow mein use kaise karein
```yaml
      - name: Deploy to server
        env:
          API_TOKEN: ${{ secrets.DEPLOY_TOKEN }}    # secret ko env var mein daalo
        run: ./deploy.sh
```
- `${{ secrets.DEPLOY_TOKEN }}` → GitHub run-time par asli value bhar deta hai.
- Logs mein secret **masked** (`***`) dikhता hai — leak nahi hota.

> **Important:** `${{ secrets.NAME }}` sirf ek placeholder hai. Asli value kabhi YAML ya code mein mat likho. Real credentials kabhi expose nahi karte — yeh #1 security rule hai (Module 19 mein aur).

### Built-in secret
`${{ secrets.GITHUB_TOKEN }}` — GitHub har run ke liye **apne aap** ek temporary token deta hai (aapko banana nahi padta). Deploy, PR comment, release jaise kaam ke liye use hota hai.

---

## 18.6 — Complete Working Example #2: Deploy to GitHub Pages

File: **`/student-portfolio/.github/workflows/deploy.yml`**

Jab `main` par push ho, yeh workflow site ko **GitHub Pages** par live kar deta hai. Yeh GitHub ka official, modern Pages deployment hai (koi third-party token nahi chahiye — built-in `GITHUB_TOKEN` + OIDC use hota hai).

```yaml
# .github/workflows/deploy.yml
name: Deploy to GitHub Pages

on:
  push:
    branches: [ main ]          # sirf main par push -> deploy
  workflow_dispatch:            # manual "Run workflow" button bhi

# GITHUB_TOKEN ko Pages deploy ke liye zaroori permissions
permissions:
  contents: read                # repo code padhne ke liye
  pages: write                  # GitHub Pages par likhne/deploy ke liye
  id-token: write               # secure OIDC deployment ke liye

# Ek time par ek hi deploy; naya aaye to purana cancel na karo
concurrency:
  group: "pages"
  cancel-in-progress: false

jobs:
  # Job 1: site ko build karke artifact banao
  build:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout
        uses: actions/checkout@v4

      - name: Setup Pages                 # Pages ke liye config load karo
        uses: actions/configure-pages@v5

      - name: Upload artifact             # site files ko package karo
        uses: actions/upload-pages-artifact@v3
        with:
          path: '.'                       # poora repo (static HTML site)

  # Job 2: build ke baad actual deploy
  deploy:
    needs: build                          # pehle 'build' job khatam ho
    runs-on: ubuntu-latest
    environment:
      name: github-pages                  # Pages environment
      url: ${{ steps.deployment.outputs.page_url }}   # live URL output
    steps:
      - name: Deploy to GitHub Pages
        id: deployment
        uses: actions/deploy-pages@v4     # official Pages deploy action
```

### Har hisse ka matlab
- `on: push: branches: [ main ]` → sirf `main` par push hone par deploy.
- `workflow_dispatch:` → Actions tab se manual "Run workflow" button bhi.
- `permissions:` → `GITHUB_TOKEN` ko Pages deploy ke liye chahiye rights (`pages: write`, `id-token: write`). Yeh bina liye deploy fail hoga.
- `concurrency:` → ek saath do deploy na ho, race condition se bachao.
- **Job `build`:** checkout → `configure-pages` → `upload-pages-artifact` (site ko ek "artifact" mein pack karta hai; `path: '.'` = pure folder ki static files).
- **Job `deploy`:** `needs: build` isliye build ke *baad* chalegi. `actions/deploy-pages@v4` artifact ko live kar deta hai. `url:` output mein live link aata hai (GitHub UI mein dikhega).

### Repo mein Pages enable karna (one-time UI)
Settings → **Pages** → **Source** = **"GitHub Actions"** choose karo. (Purana "Deploy from a branch" nahi.)

### EXPECTED OUTPUT (illustrative)
```
✓ build
   ✓ Checkout
   ✓ Setup Pages
   ✓ Upload artifact            Artifact 'github-pages' uploaded (2 files)
✓ deploy
   ✓ Deploy to GitHub Pages     https://aisha-dev.github.io/student-portfolio/
Deployment succeeded ✅
```
Ab aapki site live: `https://<username>.github.io/student-portfolio/`

---

## 18.7 — CI + CD ko jodna (Module 17 se continuity)

Module 17 mein teammates PR bhejte the. Ab CI un PRs par apne aap chalegi:
- **PR khulte hi** → `ci.yml` chalti hai → lint + test. Reviewer ko green/red turant dikhta hai.
- **Branch Protection Rule** (Settings → Branches): "Require status checks to pass before merging" on karo → agar CI red hai to **merge button disabled**. Ab tooti hui cheez `main` mein ja hi nahi sakti.
- **PR merge hote hi** (`main` par push) → `deploy.yml` chalti hai → site apne aap live update.

```
Teammate PR -> ci.yml (lint+test) -> ✅ required check -> Reviewer approve
      -> Merge to main -> deploy.yml -> GitHub Pages live 🎉
```
Yeh poora loop = asli industry CI/CD. `student-portfolio` ab professional-grade hai.

---

## COMMON MISTAKES (GitHub Actions)
- YAML mein **TAB** use karna → "invalid workflow file" error. Sirf spaces.
- File galat jagah (`.github/workflow/` ya root mein) → GitHub ko milti hi nahi. Sahi: `.github/workflows/`.
- `actions/checkout` bhoolna → baaki steps ko code hi nahi milta.
- Secret ko code/YAML mein hardcode karna → leak + security risk. Hamesha `${{ secrets.NAME }}`.
- `permissions:` na dena jab Pages/PR par likhna ho → "Permission denied".
- Action ka version pin na karna (`@v4`) → kal ko koi update aapka build tod sakta hai.

## TROUBLESHOOTING
| Error | Wajah | Fix |
|-------|-------|-----|
| `Invalid workflow file ... (Line: x)` | YAML indentation/TAB galat | spaces se theek karo, YAML linter use karo |
| `npm: command not found` | Node setup step nahi | `actions/setup-node@v4` add karo checkout ke baad |
| `Error: Resource not accessible by integration` | permissions kam | `permissions:` block sahi se do |
| workflow chali hi nahi | file galat folder / galat `on:` event | `.github/workflows/*.yml` + sahi event check karo |
| Pages 404 | Source "GitHub Actions" set nahi | Settings → Pages → Source = GitHub Actions |

## BEST PRACTICES
- Actions ko version se pin karo (`@v4`), floating `@main` se bacho.
- Secrets hamesha GitHub Secrets mein, kabhi code mein nahi.
- CI jaldi fail kare — chhote, tez checks pehle.
- `npm ci` use karo (`npm install` nahi) CI mein — reproducible.
- Zaroori checks ko Branch Protection se "required" banao.
- Workflow ko chhota aur focused rakho; ek file CI, doosri deploy.

---

## 📝 Practice Pack — Module 18

### A) MCQ (5)
**Q1.** GitHub Actions workflow files kis folder mein rakhi jaati hain?
- a) `/workflows/`
- b) `.github/workflows/`
- c) `.git/actions/`
- d) `/actions/`

**Q2.** `on: push: branches: [ main ]` ka matlab?
- a) Har branch par chale
- b) Sirf `main` par push hone par chale
- c) PR par chale
- d) Kabhi na chale

**Q3.** Secret ko workflow mein use karne ka sahi tarika?
- a) Seedha value likho
- b) `${{ secrets.NAME }}`
- c) `$SECRET`
- d) `env.NAME`

**Q4.** Code ko runner par laane ke liye kaunsa action chahiye (aur aam taur par pehla step)?
- a) `actions/setup-node@v4`
- b) `actions/deploy-pages@v4`
- c) `actions/checkout@v4`
- d) `actions/cache@v4`

**Q5.** YAML mein sabse common galti kya hai jo workflow ko fail karti hai?
- a) Comments likhna
- b) TAB / galat indentation
- c) `name:` dena
- d) Lists banana

### B) Command/Config Exercises (3)
1. `student-portfolio` mein CI workflow ke liye sahi folder aur file path kya hoga? (full path likho)
2. Ek workflow likho jo *sirf* manual button (`workflow_dispatch`) se chale aur terminal par `echo "Hello CI"` print kare. (minimal YAML)
3. `package.json` mein ek `lint` script add karo jo `htmlhint index.html` chalaye. (sirf scripts block)

### C) Debugging (2)
1. Developer ne workflow `.github/workflow/ci.yml` (singular "workflow") mein rakhi. Chali hi nahi. Problem + fix batao.
2. Workflow mein `npm run lint` fail ho raha hai: `npm: command not found`. Steps mein sirf checkout hai. Fix kya?

### D) Real-World Scenario (1)
Aapki team chahti hai ki tooti hui PR `main` mein merge hi na ho sake. CI to bani hai. Ab kya extra setup karoge taaki CI pass hona *zaroori* ho merge se pehle? (2-3 line)

### E) Practical Assignment (1)
`student-portfolio` par:
1. `package.json` banao `lint` + `test` scripts ke saath (upar waale example jaisa).
2. `.github/workflows/ci.yml` add karo jo push/PR par lint+test chalaye.
3. `.github/workflows/deploy.yml` add karo jo `main` par GitHub Pages deploy kare.
4. Settings → Pages → Source = GitHub Actions set karo.
5. Push karo, Actions tab mein dono workflow green dekho, live URL kholo.
Submit: repo link + Actions run ka screenshot + live Pages URL.

---

## ✅ Answer Key — Module 18

**MCQ:** Q1 → **b** · Q2 → **b** · Q3 → **b** · Q4 → **c** · Q5 → **b**

**Exercises:**
1. `student-portfolio/.github/workflows/ci.yml`
2.
```yaml
name: Manual Hello
on:
  workflow_dispatch:
jobs:
  hello:
    runs-on: ubuntu-latest
    steps:
      - name: Say hello
        run: echo "Hello CI"
```
3.
```json
"scripts": {
  "lint": "htmlhint index.html"
}
```

**Debugging:**
1. Folder ka naam galat hai — `.github/workflow/` nahi, **`.github/workflows/`** (plural "workflows") hona chahiye. GitHub sirf is exact path ko dhoondhta hai. File ko sahi folder mein move karo → re-push.
2. `npm`/Node runner par setup nahi hua. Checkout ke baad **`actions/setup-node@v4`** (with `node-version`) step add karo, phir `npm ci`, phir `npm run lint`.

**Scenario:** **Branch Protection Rule** lagao. Settings → Branches → `main` ke liye rule add karo → **"Require status checks to pass before merging"** on karo aur CI check ko required select karo (+ chaho to "Require a pull request before merging"). Ab CI red hone par merge button disabled rahega — tooti PR merge hi nahi hogi.

**Assignment:** Evaluate — `package.json` sahi scripts ke saath, `ci.yml` push/PR par lint+test green, `deploy.yml` se Pages live, Source = GitHub Actions set, aur live URL khulta ho. ✅

---

➡️ **Next:** [Module 19 — Security (SSH keys, signed commits, safe force-push)](./module-19-security.md) — ab apne repo ko surakshit aur apni identity verified banana seekhenge.
