# 00 — Roadmap & Syllabus (Master Blueprint)

## 1. Course Overview

**Goal:** Ek absolute beginner ko step-by-step le jaana ek industry-ready Git & GitHub developer tak. Course khatam hone par student jaanega: **WHAT, WHY, WHEN, HOW, internally kya hota hai, kya output aayega, kaunsi galti avoid karni hai, aur error se recover kaise karna hai.**

- Har major command **20-step framework** se — dekho [TEACHING-FRAMEWORK.md](./TEACHING-FRAMEWORK.md)
- Ek continuous project **`student-portfolio`** poore course mein
- Language: **Simple Hinglish**
- Har command: BEFORE STATE → COMMAND → EXPECTED OUTPUT → AFTER STATE → WHY IT MATTERS

| Level | Theme | Modules |
|-------|-------|---------|
| 1 | Git Fundamentals | 1–4 |
| 2 | Daily Git Workflow | 5–7 |
| 3 | Branching, Merging & GitHub | 8–11 |
| 4 | Advanced Git | 12–16 |
| 5 | Industry Workflows & CI/CD | 17–20 |

## 2. Module-wise Syllabus

**L1:** M1 Version Control · M2 Terminal · M3 Installation/Config · M4 First Repository
**L2:** M5 File Tracking · M6 Commit Management · M7 Ignoring Files
**L3:** M8 Branch Management · M9 Merging · M10 GitHub · M11 Remote Commands
**L4:** M12 Undoing · M13 Stashing · M14 Rebase · M15 Advanced Ops · M16 Internals
**L5:** M17 Team Collaboration · M18 GitHub Actions · M19 Security · M20 Real-World Project

(Full command list har module file mein hai.)

## 3. Command Coverage Checklist (~85)
Terminal: pwd, ls, cd, mkdir, touch, cat, clear
Setup: git --version, config user.name/email, config --list, init.defaultBranch
Core: init, status, status -s, add, add ., add -A, add -u, add -p, diff, diff --staged, rm, rm --cached, mv, commit, -m, -am, --amend, log, --oneline, --graph, --stat, show
Ignore: .gitignore, check-ignore
Branch/Merge: branch, -a, -d, -D, switch, switch -c, checkout, merge, --no-ff, --abort
Remote: remote, -v, add origin, set-url, clone, fetch, pull, push, -u, --set-upstream
Undo: restore, restore --staged, reset, --soft, --mixed, --hard, revert, clean
Stash: stash, push, list, show, apply, pop, drop, clear
Rebase: rebase, -i, --continue, --abort, --skip
Advanced: cherry-pick, reflog, bisect, blame, tag, worktree
CI/CD & Security: GitHub Actions YAML, ssh-keygen, commit -S, push --force-with-lease

## 4. Learning Roadmap
L1 (repo bana sakta hoon) → L2 (daily Git) → L3 (team ke saath) → L4 (Git master) → L5 (industry-ready). Koi level skip mat karo.

## 5. Estimated Duration
~100 hours total (58 learning + 42 practice). Per-module breakdown README mein. Pace: 2 hr/day → ~7-8 weeks.

## 6. Project Mapping — `student-portfolio`
M2 folder · M3 configure · M4 init+commit · M5-6 add files/commits · M7 .gitignore · M8 feature branch · M9 merge+conflict · M10 GitHub repo · M11 push/pull · M12 undo · M13 stash · M14 rebase · M15 tag/bisect · M16 .git internals · M17 GitHub Flow · M18 CI · M19 SSH+signed · M20 4-dev team.

## 7. Prerequisites & Software
Prereq: koi coding knowledge zaroori nahi. Software (free): Git, VS Code, Terminal/Git Bash, browser, GitHub account. OS: Windows/macOS/Linux teeno covered.

## 8. Assessment Plan
Per lesson: 5 MCQ + 3 command exercises + 2 debugging + 1 scenario + 1 assignment (answer keys alag).
Per module: quiz + mini lab. Level-end: 4 checkpoints. Final: Module 20 capstone.
Grading: lesson 20% · quizzes 20% · checkpoints 25% · capstone 35%.

## Interactive Commands (jab aap chat mein type karein)
`START MODULE 1` · `NEXT COMMAND` · `DEEP EXPLANATION` · `PRACTICAL LAB` · `TEACHING SCRIPT` · `CREATE PPT` · `ASSIGNMENT` · `NEXT MODULE`
