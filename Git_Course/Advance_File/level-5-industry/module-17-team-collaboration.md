# Module 17 — Team Collaboration (Feature Branches, Pull Requests, Code Reviews & Workflows)

> **Level 5 — Industry Workflows & CI/CD**
> Ab tak aapne Git akele (solo) use kiya hai. Is module mein seekhenge ki **team ke saath** kaise kaam hota hai — jaise aap kisi company mein 5-10 developers ke saath milke ek project banate ho. Yehi skill interview aur internship mein sabse zyada poochi jaati hai.

---

## Is module mein kya seekhenge?

1. **Feature Branches** — har kaam ke liye alag branch kyun
2. **Pull Requests (PR)** — poora lifecycle + acchi PR description
3. **Code Reviews** — review kaise dete hain, kaise lete hain
4. **Merge Conflicts in a team** — jab do log ek hi file chhedte hain
5. **GitHub Flow** — simple workflow + diagram
6. **Git Flow** — bada structured workflow (main/develop/feature/release/hotfix) + diagram
7. **Trunk-Based Development** — modern, fast workflow
8. **Comparison** — teeno mein se kaunsa kab use karein
9. **Realistic PR Walkthrough** — `student-portfolio` par multi-developer simulation

---

## 17.0 — Pehle samjho: team mein problem kya hai?

Solo kaam mein aap `main` branch par seedha commit karte the. Lekin team mein agar sab log seedha `main` par kaam karein to:

- Kisi ka adhoora (half-done) code `main` ko tod dega.
- Do log ek saath same cheez badlenge → clash.
- Kisne kya badla, kyun badla — koi record nahi.
- Review ka koi mauka nahi — bug seedha production mein.

**Solution:** Har developer apni alag **feature branch** par kaam kare, phir **Pull Request** bhej kar team se review karwa ke `main` mein merge kare.

```
                     main (hamesha stable, "sacred")
                      |
      +---------------+----------------+
      |               |                |
 feature/navbar  feature/contact   bugfix/footer
   (Aisha)          (Rohan)          (Priya)
```

---

## 17.1 — Feature Branches (har kaam ke liye alag branch)

COMMAND:            `git switch -c feature/<naam>`
PURPOSE:            Ek nayi branch banao jahan aap ek *single* feature ya fix par kaam karoge, `main` ko bina chhede.
WHY:                `main` hamesha deployable (chalne layak) rehni chahiye. Feature branch ek "safe sandbox" hai.

### Real-Life Analogy
Socho ek kitaab ka **final clean copy** library mein rakhi hai (= `main`). Aap usme seedha pen se likhoge to kitaab kharab. Isliye aap ek **photocopy** nikaalte ho (= feature branch), usme likhte ho, galti sudharte ho, aur jab perfect ho jaaye tabhi librarian (= reviewer) ko dikhaate ho ki final copy mein add karein.

### Branch naming convention (industry standard)
Acchi team mein branch ke naam bolte hi pata chal jaata hai ki kya ho raha hai:

| Prefix | Matlab | Example |
|--------|--------|---------|
| `feature/` | naya feature | `feature/contact-form` |
| `bugfix/` | bug theek karna | `bugfix/navbar-overlap` |
| `hotfix/` | urgent production fix | `hotfix/broken-login` |
| `chore/` | cleanup/config | `chore/update-readme` |
| `docs/` | documentation | `docs/setup-guide` |

### PRACTICAL DEMO — student-portfolio par
Maan lo aapko ek contact form add karna hai:

```bash
# Pehle main ko latest karo (bahut zaroori!)
git switch main
git pull origin main

# Ab feature branch banao aur usme switch karo
git switch -c feature/contact-form
```

EXPECTED OUTPUT:
```
Switched to a new branch 'feature/contact-form'
```

AFTER STATE: Aap ab `feature/contact-form` par ho. Jo bhi commit karoge woh is branch par jaayega, `main` safe rahegi.

> **Golden rule:** Feature branch banane se *pehle* hamesha `git pull origin main` karo, taaki aap latest code se shuru karo — warna baad mein bade conflicts aate hain.

### Best Practices (feature branches)
- Ek branch = ek chhota, focused kaam. 500 lines se chhota PR review karna aasaan.
- Branch ki life chhoti rakho (1-3 din). Lambi branch = bade conflicts.
- Branch ko regularly `main` se update karte raho (`git pull origin main` phir merge/rebase).

---

## 17.2 — Pull Request (PR) — poora lifecycle

### PR hai kya?
**Pull Request** = aap GitHub se *request* karte ho: "Meri feature branch ka code `main` mein pull (le) lo." Yeh ek **discussion + review + merge** ka jagah hai. (GitLab mein ise *Merge Request* bolte hain — same cheez.)

### Real-Life Analogy
PR ek **school assignment submission** jaisa hai: aap kaam karte ho (commits), teacher ko submit karte ho (PR open), teacher check karta hai aur comment deta hai (review), aap sudhaar karte ho (naye commits), aur jab sab theek to teacher accept kar leta hai (merge).

### PR ka poora lifecycle (6 steps)

```
 1. Branch banao + commits karo
          |
          v
 2. Branch GitHub par push karo  (git push -u origin feature/contact-form)
          |
          v
 3. GitHub par "Open Pull Request" dabao  (base: main  <--  compare: feature/contact-form)
          |
          v
 4. Reviewers add karo + achhi description likho
          |
          v
 5. Review -> comments -> changes -> naye commits (PR apne aap update)
          |
          v
 6. Approve mila + CI green -> MERGE -> branch delete
```

### Step 2 — branch push karna
```bash
git push -u origin feature/contact-form
```
EXPECTED OUTPUT (illustrative):
```
Enumerating objects: 7, done.
Counting objects: 100% (7/7), done.
Writing objects: 100% (4/4), 820 bytes | 820.00 KiB/s, done.
To https://github.com/aisha-dev/student-portfolio.git
 * [new branch]      feature/contact-form -> feature/contact-form
branch 'feature/contact-form' set up to track 'origin/feature/contact-form'.
remote: Create a pull request for 'feature/contact-form' on GitHub by visiting:
remote:   https://github.com/aisha-dev/student-portfolio/pull/new/feature/contact-form
```
`-u` (= `--set-upstream`) branch ko remote se jod deta hai, taaki agli baar sirf `git push` kaafi hai.

### Step 3 — PR open karna
GitHub repo kholo → ek yellow banner aayega **"Compare & pull request"** → us par click.
- **base** = `main` (jahan merge karna hai)
- **compare** = `feature/contact-form` (jo code laa rahe ho)

### Ek acchi PR description kaisi hoti hai?
Yeh interview mein bhi poocha jaata hai. Template yaad rakho:

```markdown
## What (Kya kiya)
Contact form add kiya homepage par — naam, email aur message field ke saath.

## Why (Kyun)
Visitors ab directly message bhej sakte hain. Issue #42 close karta hai.

## How (Kaise)
- `contact.html` naya page banaya
- `style.css` mein form styling add ki
- Navbar mein "Contact" link joda

## Screenshots
(before/after images ya GIF)

## How to test (Kaise check karein)
1. `contact.html` browser mein kholo
2. Form bharo, Submit dabao
3. Success message dikhna chahiye

## Checklist
- [x] Code locally test kiya
- [x] Responsive (mobile par bhi theek)
- [ ] Reviewer approval pending
```

> **Keyword magic:** PR description mein `Closes #42` ya `Fixes #42` likho — merge hote hi woh GitHub Issue apne aap band ho jaayega.

### Draft PR
Agar kaam adhoora hai par early feedback chahiye, to **"Create draft pull request"** use karo. Draft PR merge nahi ho sakta jab tak aap "Ready for review" na daba do. Ye accidental merge rokta hai.

### COMMON MISTAKES (PR)
- Bahut bada PR (2000+ lines) — koi theek se review nahi kar paata.
- Description khaali chhod dena — reviewer ko kuch samajh nahi aata.
- `main` ko base ke bajaye galat branch choose karna.
- Push karna bhool jaana — PR purane commit dikhata rahega.

---

## 17.3 — Code Reviews (dena aur lena)

Code review = koi doosra developer aapka code padh kar comment deta hai *merge se pehle*. Yeh team ki #1 quality safeguard hai.

### Review kaise DEN (as a reviewer)

GitHub par PR ke **"Files changed"** tab mein kisi line par hover karke `+` dabao → comment likho. Phir upar **"Review changes"** se teen options:

| Option | Kab use karein |
|--------|----------------|
| **Comment** | Sirf baat-cheet, koi decision nahi |
| **Approve** | Code theek hai, merge ho sakta hai |
| **Request changes** | Problem hai, merge se pehle theek karo |

**Acche review ke rules (professional):**
- **Code ko criticize karo, insaan ko nahi.** "Yeh variable naam confusing hai" ✅ vs "Tumhe naming aati hi nahi" ❌
- **Kyun** batao, sirf kya nahi. "Isse rename karo kyunki `x` se pata nahi chalta ki kya store ho raha hai."
- **Suggest karo, dictate mat karo.** "Kya hum ismein `const` use kar sakte hain?"
- Chhoti cheezon (spacing, naam) ko **nit:** likho — matlab blocking nahi.
- Acchi cheez ki **tareef** bhi karo: "Yeh clean solution hai 👍"
- GitHub ka **suggestion block** use karo — reviewer seedha fixed code suggest kar sakta hai:
  ````markdown
  ```suggestion
  const userEmail = form.email.value;
  ```
  ````
  Author ek click mein isse accept kar sakta hai.

### Review kaise LEN (as an author)
- Defensive mat bano — review aapke code par hai, aap par nahi.
- Har comment ka jawab do — ya fix karo, ya politely explain karo.
- Agree nahi? Respectfully discuss karo, reason do.
- "Thanks for catching this!" bolna normal aur professional hai.

### Changes ke baad PR update karna
Reviewer ne changes maange. Aap wahi branch par fix karte ho:
```bash
# Abhi bhi feature/contact-form par ho
# ...code theek karo...
git add contact.html
git commit -m "fix: email field ko required banaya (review feedback)"
git push
```
PR **apne aap** naye commit dikha dega — naya PR banane ki zaroorat nahi. Reviewer ko dobara review ke liye request kar do.

---

## 17.4 — Merge Conflicts in a Team

Jab **do developers** same file ki **same lines** badalte hain, Git confuse ho jaata hai ki kaunsa rakhe — yeh **merge conflict** hai.

### Real-Life Analogy
Do log Google Doc ke bina ek hi paragraph ko apne-apne copy mein alag likh dete hain. Jab dono ko jodna ho, to koi insaan decide karega kaunsa rakhna hai. Git woh insaan aapko banata hai.

### Scenario — student-portfolio
- **Aisha** ne `index.html` ke `<h1>` ko "My Portfolio" banaya, merge ho gaya `main` mein.
- **Rohan** ki branch mein usne wahi `<h1>` "Student Portfolio" likha tha. Ab Rohan jab apni branch update karta hai:

```bash
git switch feature/projects-section
git pull origin main
```
EXPECTED OUTPUT:
```
Auto-merging index.html
CONFLICT (content): Merge conflict in index.html
Automatic merge failed; fix conflicts and then commit the result.
```

### Conflict file aisi dikhegi:
```html
<<<<<<< HEAD
    <h1>Student Portfolio</h1>
=======
    <h1>My Portfolio</h1>
>>>>>>> origin/main
```
- `<<<<<<< HEAD` se `=======` tak = **aapka** (Rohan ka) version
- `=======` se `>>>>>>> origin/main` tak = **doosron ka** (main ka) version

### Conflict resolve karna
1. File kholo, decide karo kya rakhna hai (ya dono ko mila do).
2. Conflict markers (`<<<<<<<`, `=======`, `>>>>>>>`) **hata do**.
3. Final saaf code chhodo:
   ```html
       <h1>My Portfolio</h1>
   ```
4. Mark resolved aur commit:
```bash
git add index.html
git commit          # Git ek default merge message dega, bas save karo
git push
```

> **Team etiquette:** Conflict ho to ghabrao mat. Agar samajh na aaye kaunsa version sahi hai, to **doosre developer se baat karo** (Aisha se), apne aap uska code mat delete karo.

### Conflict se bachne ke tips
- Branch ko chhota aur short-lived rakho.
- Roz `git pull origin main` karke apni branch ko update rakho.
- Team mein files baant lo — sab ek hi file na chhedein.
- Agar sab kuch bigad gaya: `git merge --abort` se safely wapas aa jao.

---

## 17.5 — GitHub Flow (sabse simple workflow)

Choti teams aur continuous-deployment (jaise websites) ke liye best. Sirf **ek** long-living branch: `main`.

### Rules
1. `main` hamesha deployable.
2. Kaam ke liye `main` se branch nikaalo.
3. Commits karo, push karo.
4. PR kholo, review karao.
5. Approve + CI green → `main` mein merge.
6. `main` turant deploy ho jaati hai.

### Diagram
```
main ──●──────●──────────────●────────●──►  (hamesha deployable, roz deploy)
        \            ↑       /        ↑
         \           PR     /         PR merge
          ●───●───●  feature/contact-form
                   (Aisha)
```

- **Fayda:** Simple, seekhna aasaan, tez delivery.
- **Nuksaan:** Formal "release" versions nahi — har merge seedha live. Bade products ke liye thoda risky.
- **Kab:** Web apps, startups, open-source, SaaS jo roz deploy hote hain.

---

## 17.6 — Git Flow (bada, structured workflow)

Bade products ke liye jinki **versioned releases** hoti hain (jaise v1.0, v1.1, mobile apps, desktop software). Isme **do** permanent branches + 3 temporary branch types.

### Branches
| Branch | Type | Kaam |
|--------|------|------|
| `main` | permanent | sirf released, production code (har merge ek version) |
| `develop` | permanent | agli release ka integration area (sab features yahan jurte hain) |
| `feature/*` | temporary | naye features, `develop` se banti hai, `develop` mein milti hai |
| `release/*` | temporary | release ki final testing/polish, `develop` se banti, `main`+`develop` dono mein |
| `hotfix/*` | temporary | production ka urgent fix, `main` se banti, `main`+`develop` dono mein |

### Diagram
```
hotfix/*         ●─────────┐ (urgent prod fix)
                /           \
main    ───●───────────●─────●────────────●───►   (v1.0)   (v1.0.1)   (v1.1)
            \          |↑                 ↑
             \         ||  release/1.1    | (release tested -> main + develop)
develop  ●────●───●────●●────●───────●────●───►
              \      \       /        \
               \      ●──●──●          ●──●  feature/payments
                \    feature/login
                 ●──●  feature/navbar
```

### Flow
1. Feature: `develop` se `feature/x` → kaam → PR → `develop` mein merge.
2. Release ready: `develop` se `release/1.1` → sirf bug fixes/polish → test → `main` mein merge (tag `v1.1`) + wapas `develop` mein bhi merge.
3. Production bug: `main` se `hotfix/x` → fix → `main` mein merge (tag `v1.1.1`) + `develop` mein bhi merge.

- **Fayda:** Bahut structured, parallel releases, clear versioning.
- **Nuksaan:** Complex, bahut branches, chhoti team ke liye overkill, slow.
- **Kab:** Versioned/released software, enterprise, mobile/desktop apps.

---

## 17.7 — Trunk-Based Development (modern, tez)

Sab developers ek hi "trunk" (= `main`) ke bahut **paas** rehte hain. Branches bahut chhoti (ghante/1 din) ya kabhi-kabhi seedha main par chhote commits. Roz kai baar merge.

### Diagram
```
main ──●─●─●─●─●─●─●─●─●─●─●──►  (sab chhote-chhote commits roz, kai baar)
        ↑ ↑   ↑ ↑   ↑
        chhoti branches, kuch ghanton mein merge (CI/feature flags ke saath)
```

- Adhoora feature chhupane ke liye **feature flags** use hote hain (code main mein hai par off hai).
- Strong automated testing (CI) + fast review zaroori.
- **Fayda:** Bahut kam conflicts, super fast, "continuous integration" ka asli roop. Google, Facebook aise kaam karte hain.
- **Nuksaan:** Strong CI + discipline + feature flags ki zaroorat. Naye logon ke liye risky.
- **Kab:** Mature teams, strong test coverage, roz-roz deploy.

---

## 17.8 — Comparison: kaunsa workflow kab?

| Pehlu | GitHub Flow | Git Flow | Trunk-Based |
|-------|-------------|----------|-------------|
| Permanent branches | 1 (`main`) | 2 (`main`+`develop`) | 1 (`main`) |
| Complexity | Low | High | Low (par discipline high) |
| Branch life | kuch din | din-hafte | ghante |
| Release style | continuous deploy | versioned releases | continuous deploy |
| Conflicts | thode | zyada | sabse kam |
| CI ki zaroorat | medium | medium | bahut high |
| Best for | web apps, startups, open-source | versioned/enterprise software | mature, high-speed teams |
| Beginner-friendly? | ✅ Haan | ⚠️ thoda mushkil | ❌ Nahi (advanced) |

**Seedha jawab (interview ke liye):**
- Chhoti team / website / seekh rahe ho → **GitHub Flow**.
- Versioned product, scheduled releases, support purane versions → **Git Flow**.
- Experienced team, strong CI, zyada speed chahiye → **Trunk-Based**.

> **student-portfolio** ke liye hum **GitHub Flow** use karenge — simple aur industry mein sabse common.

---

## 17.9 — Realistic Multi-Developer PR Walkthrough (student-portfolio)

Maan lo 3 developers ek saath `student-portfolio` par kaam kar rahe hain (GitHub Flow):
- **Aisha** → navbar
- **Rohan** → projects section
- **Priya** → footer fix

Repo pehle se GitHub par hai: `https://github.com/aisha-dev/student-portfolio`

### Day 1 — Sab apni branch banate hain
```bash
# Aisha
git switch main && git pull origin main
git switch -c feature/navbar

# Rohan (apne laptop par)
git switch main && git pull origin main
git switch -c feature/projects-section

# Priya
git switch main && git pull origin main
git switch -c bugfix/footer-year
```

### Aisha kaam karke PR kholti hai
```bash
# navbar add karne ke baad
git add index.html style.css
git commit -m "feat: responsive navbar add kiya"
git push -u origin feature/navbar
```
GitHub par PR #1 open karti hai (base `main` ← compare `feature/navbar`), achhi description likhti hai, aur **Rohan ko reviewer** add karti hai.

### Rohan review karta hai
Rohan "Files changed" mein dekhta hai, ek line par comment karta hai:
> nit: `nav-link` class ka color hardcoded hai, kya CSS variable use kar sakte hain?

Rohan **"Request changes"** deta hai.

### Aisha fix karti hai
```bash
# feature/navbar par hi
git add style.css
git commit -m "style: nav-link color ko CSS variable se replace kiya"
git push
```
PR apne aap update. Rohan ab **"Approve"** deta hai. CI (Module 18!) green hai → Aisha **"Merge pull request"** → **"Delete branch"**.

### Ab Rohan ko conflict milta hai (realistic!)
Rohan ki branch purani hai. Usne bhi `index.html` chheda tha. Aisha ka merge ho chuka, to Rohan update karta hai:
```bash
git switch feature/projects-section
git pull origin main
```
```
Auto-merging index.html
CONFLICT (content): Merge conflict in index.html
Automatic merge failed; fix conflicts and then commit the result.
```
Rohan `index.html` kholta hai, Aisha ka navbar + apna projects section **dono** rakhta hai (kuch delete nahi karta), markers hata kar:
```bash
git add index.html
git commit -m "merge: main ke navbar ke saath projects section mila diya"
git push
```
Phir PR #2 kholta hai, Priya ko reviewer banata hai.

### Priya ka chhota bugfix
```bash
git add index.html
git commit -m "fix: footer mein year 2024 se 2025 kiya"
git push -u origin bugfix/footer-year
```
PR #3 — chhota, Aisha turant approve kar deti hai, merge.

### Final state
`main` mein ab navbar + projects + footer-fix — teeno saaf, review ho kar, kisi ne ek doosre ka kaam nahi toda. Yehi real team collaboration hai. ✅

---

## 📝 Practice Pack — Module 17

### A) MCQ (5)
**Q1.** Feature branch banane se pehle best practice kya hai?
- a) Seedha branch banao
- b) `main` par `git pull origin main` karke latest lo, phir branch banao
- c) Pehle PR kholo
- d) `main` delete kar do

**Q2.** PR description mein `Closes #42` likhne se kya hota hai?
- a) Kuch nahi
- b) PR merge hote hi Issue #42 apne aap band ho jaata hai
- c) PR delete ho jaata hai
- d) Branch #42 ban jaati hai

**Q3.** Code review mein `nit:` ka matlab?
- a) Must-fix bug
- b) Chhoti, non-blocking suggestion
- c) Reject karo
- d) Naya issue

**Q4.** Git Flow mein kaunsi do branches permanent hoti hain?
- a) `main` aur `feature`
- b) `develop` aur `release`
- c) `main` aur `develop`
- d) `hotfix` aur `main`

**Q5.** Trunk-Based Development mein adhoore features production se kaise chhupaate hain?
- a) Branch delete karke
- b) Feature flags se
- c) Comment karke code
- d) `main` ko lock karke

### B) Command-based Exercises (3)
1. `student-portfolio` par `feature/about-page` naam ki branch banao (latest `main` se) aur usme switch ho jao. Sahi commands likho.
2. Aapne branch par 2 commit kiye. Use pehli baar GitHub par push karo taaki tracking set ho jaaye. Command likho.
3. Reviewer ne change maanga. Aapne `about.html` fix kiya. Stage, commit (message ke saath) aur push karne ki teen commands likho.

### C) Debugging (2)
1. Rohan `git pull origin main` karta hai aur dekhta hai `CONFLICT (content): Merge conflict in index.html`. Usse resolve karne ke exact steps (markers hatane se commit tak) batao.
2. Aisha ne PR kholi par reviewer bol raha hai "I don't see your latest fix." Aisha ne commit kiya tha. Problem kya ho sakti hai aur fix kya?

### D) Real-World Scenario (1)
Aapki startup ki team 4 developers ki hai, website roz deploy hoti hai, koi versioned release nahi. Kaunsa workflow choose karoge — GitHub Flow, Git Flow ya Trunk-Based? Apna jawab 2-3 line mein justify karo.

### E) Practical Assignment (1)
`student-portfolio` par ek dost (ya dummy second account) ke saath milke:
1. Dono alag feature branch banao (`feature/skills` aur `feature/contact`).
2. Dono ek-ek PR kholo achhi description ke saath.
3. Ek doosre ki PR review karo — kam se kam 1 comment + approve.
4. Merge karo. Agar conflict aaye to resolve karke screenshot lo.
Submit: PR links + conflict resolution ka chhota note.

---

## ✅ Answer Key — Module 17

**MCQ:** Q1 → **b** · Q2 → **b** · Q3 → **b** · Q4 → **c** · Q5 → **b**

**Exercises:**
1.
```bash
git switch main
git pull origin main
git switch -c feature/about-page
```
2.
```bash
git push -u origin feature/about-page
```
3.
```bash
git add about.html
git commit -m "fix: review feedback apply kiya"
git push
```

**Debugging:**
1. (a) `index.html` kholo. (b) `<<<<<<<`, `=======`, `>>>>>>>` markers ke beech ka dekh kar sahi/dono content rakho. (c) Teeno marker lines delete karo. (d) `git add index.html` → `git commit` (default merge message save) → `git push`. Confuse ho to doosre dev se baat karo, uska code delete mat karo.
2. Aisha ne local commit to kiya par **`git push` karna bhool gayi**. PR sirf pushed commits dikhata hai. Fix: `git push` chalao, PR apne aap update ho jaayega.

**Scenario:** **GitHub Flow.** Reason: chhoti team (4 log), roz deploy, koi versioned release nahi — GitHub Flow simple hai (ek `main` + feature branches + PR), tezi se merge aur deploy hota hai. Git Flow iske liye overkill (do permanent branches + release/hotfix) hai, aur Trunk-Based ke liye bahut strong CI + experience chahiye.

**Assignment:** Evaluate — 2 branches banin, 2 PR achhi description ke saath khuli, cross-review hua (comment + approve), merge hua, aur conflict (agar aaya) resolve karke screenshot. ✅

---

➡️ **Next:** [Module 18 — GitHub Actions (CI/CD)](./module-18-github-actions.md) — ab PR merge hone par automatic test + deploy kaise karein, seekhenge.
