# Teaching Framework — 20-Step Command Explanation

> Yeh reference file batati hai ki course mein **har major Git command** kaise padhayi jaati hai. Har module isi structure ko follow karta hai.

Jab bhi koi Git command padhayi jaati hai, yeh 20 steps follow hote hain:

| Step | Naam | Kya hota hai |
|------|------|--------------|
| 1 | **Command Name** | Exact command likhi jaati hai, e.g. `git add index.html` |
| 2 | **Command Introduction** | Simple Hinglish mein command kya karti hai |
| 3 | **Why Do We Need This?** | Yeh command kaunsi problem solve karti hai |
| 4 | **Real-Life Analogy** | Ek aasaan real-world example |
| 5 | **Command Syntax** | General syntax, e.g. `git add <file-name>` |
| 6 | **Syntax Breakdown** | Har part alag-alag samjhaya jaata hai |
| 7 | **Prerequisites** | Command chalane se pehle kya hona chahiye |
| 8 | **Before Executing** | Current project structure + Git state |
| 9 | **Exact Terminal Command** | Jo student type karega |
| 10 | **Expected Terminal Output** | Realistic output (koi fake nahi; no-output ho to bataya jaata hai) |
| 11 | **After Executing** | Exactly kya change hua |
| 12 | **Internal Working** | Git ne command ko kaise process kiya (beginner → deep) |
| 13 | **Visual Flow** | Text diagram jahan useful ho |
| 14 | **Command Variations** | Important flags/options aur unka farak |
| 15 | **Real-World Use Case** | Professional developers kaise use karte hain |
| 16 | **Common Mistakes** | Beginners kya galti karte hain |
| 17 | **Troubleshooting** | Common errors aur unka fix |
| 18 | **Best Practices** | Safe, recommended tarika |
| 19 | **Student Practice** | 3 exercises — Easy / Medium / Challenging |
| 20 | **Interview Preparation** | 3 interview Q + answers + 1 scenario Q |

---

## Output format (Rule 8) — har command ke liye block

```
COMMAND:            [Exact Git command]
PURPOSE:            [Simple Hinglish explanation]
WHY:                [Why this command is needed]
SYNTAX:             [General syntax]
SYNTAX BREAKDOWN:   [Explain every part]
BEFORE STATE:       [Repository condition]
PRACTICAL DEMO:     [Exact commands]
EXPECTED OUTPUT:    [Realistic output]
AFTER STATE:        [What changed]
INTERNAL WORKING:   [How Git processed it]
VARIATIONS:         [Important flags/options]
REAL-WORLD USE CASE:[Professional example]
COMMON ERRORS:      [Problems and solutions]
BEST PRACTICES:     [Safe recommendations]
PRACTICE:           [Student exercises]
INTERVIEW QUESTIONS:[Questions and answers]
```

## Visual flow example (staging model)

```
Working Directory
       |
       |  git add
       v
Staging Area (Index)
       |
       |  git commit
       v
Local Repository
       |
       |  git push
       v
Remote Repository (GitHub)
```

## Golden rules (Rule 9 — Technical Accuracy)
- Sirf valid Git commands.
- Modern practices preferred (`git switch`/`git restore` over old `git checkout` where sensible); deprecated tarike bhi samjhaye jaate hain.
- Fake output kabhi nahi; illustrative ho to label kiya jaata hai.
- Windows / Linux / macOS differences clearly bataye jaate hain.
- Risky/destructive commands (`reset --hard`, `clean`, force push) ko pehle warn kiya jaata hai + recovery dikhayi jaati hai.
- Real credentials kabhi expose nahi.

## Per-lesson practice pack (Rule 6) — har lesson ke baad
- 5 MCQs · 3 command-based exercises · 2 debugging questions · 1 real-world scenario · 1 practical assignment · (answer keys alag)
