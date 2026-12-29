# 5 Free Claude Skills That Took Over GitHub

Install and use all 5 free open-source Claude Code skills from the **@kiru.tech** reel — verified upstream links, official install commands, and recommended setup order.

> Checked on 29 December 2026. All 5 repositories are free and open source (MIT or Apache-2.0).

## Read this first (the honest version)

- **Install one or two first** instead of everything at once so you can feel what each skill changes in your workflow.
- **Security audit isolation:** Cloudflare explicitly recommends running `security-audit-skill` inside a disposable container or VM (such as Docker) and starting your agent *outside* the repository being audited.
- **Interactive helper included:** Read [`install.sh`](install.sh) or [`install.ps1`](install.ps1) first, then run it to install whichever subset you want using each project's official upstream method.

---

## Quick Install (Interactive Helper)

**macOS / Linux:**
```bash
git clone https://github.com/skillahollic/5-free-claude-skills.git
cd 5-free-claude-skills
chmod +x install.sh
./install.sh
```

**Windows (PowerShell):**
```powershell
git clone https://github.com/skillahollic/5-free-claude-skills.git
cd 5-free-claude-skills
.\install.ps1
```

Or copy any individual command below.

---

## 5. Hallmark — Anti-AI-Slop Design Skill (Together AI)
- **GitHub:** https://github.com/nutlope/hallmark (MIT) · https://www.usehallmark.com/
- **Best for:** Building new pages or redesigning UI so Claude avoids generic AI tropes (purple gradients, identical card grids, weak hierarchy).
- **Install:**
  ```bash
  npx skills add nutlope/hallmark -g
  ```
  *(Or inside Claude Code: `/plugin marketplace add nutlope/hallmark` then `/plugin install hallmark@hallmark`.)*
- **Quick start:** `/hallmark <describe your page>`, `/hallmark audit ./index.html`, or `/hallmark redesign ./src/app`.

## 4. Cloudflare Security Audit Skill — Two-Pass Vulnerability Audits
- **GitHub:** https://github.com/cloudflare/security-audit-skill (MIT)
- **Best for:** Auditing an AI-built app or pull request for real exploitable vulnerabilities, with an independent second verification pass to cut false alarms.
- **Install:**
  ```bash
  git clone https://github.com/cloudflare/security-audit-skill.git ~/src/security-audit-skill
  mkdir -p ~/.claude/skills
  rm -rf ~/.claude/skills/security-audit
  cp -rL ~/src/security-audit-skill/skills/security-audit ~/.claude/skills/security-audit
  ```
- **Quick start:** Start Claude Code outside the target repo (ideally in Docker) and prompt: `security audit this codebase` or `write a threat model file for this repository`.

## 3. Impeccable — Pre-Ship UI, Spacing & Layout Review
- **GitHub:** https://github.com/pbakaus/impeccable (Apache-2.0) · https://impeccable.style
- **Best for:** Catching messy spacing, visual hierarchy issues, accessibility gaps, and layout bugs across 24 commands plus a 63-rule slop detector.
- **Install (from your project root):**
  ```bash
  npx impeccable install
  ```
  *(Also available as a Claude Code plugin: `/plugin marketplace add pbakaus/impeccable`.)*
- **Quick start:** `/impeccable init`, then `/impeccable critique <target>` or `/impeccable polish <target>`.

## 2. Ponytail — Lean "Lazy Senior Dev" Mode
- **GitHub:** https://github.com/DietrichGebert/ponytail (MIT) · https://ponytail.dev
- **Best for:** Stopping Claude Code from over-engineering — checks existing repo code and standard libraries first and writes the minimum maintainable code that works.
- **Install (send as two prompts inside Claude Code):**
  ```text
  /plugin marketplace add DietrichGebert/ponytail
  ```
  ```text
  /plugin install ponytail@ponytail
  ```
- **Quick start:** Code normally once installed, or run `/ponytail-review` and `/ponytail-audit`.

## 1. Matt Pocock's Skills — Real Engineering Habits
- **GitHub:** https://github.com/mattpocock/skills (MIT) · https://aihero.dev/skills
- **Best for:** Replacing ad-hoc vibe coding with small composable workflows — aligning on requirements (`/grill-me`), specs, tickets, structured reviews, and clean handoffs.
- **Install (Claude Code):**
  ```bash
  claude plugin install mattpocock-skills@claude-plugins-official
  ```
  *(For editable local copies or other agents: `npx skills@latest add mattpocock/skills`.)*
- **Quick start:** `/setup-matt-pocock-skills` once per repo, then `/grill-me`, `/code-review`, and `/handoff`.

---

## Recommended Order to Try Them

1. **#1 (`mattpocock/skills`)** for better planning and fewer wrong turns on every feature.
2. **#2 (`ponytail`)** to keep diffs lean and maintainable.
3. **#5 (`hallmark`) + #3 (`impeccable`)** when building or polishing frontend UI.
4. **#4 (`cloudflare/security-audit-skill`)** before shipping an AI-built app to real users.

---
Made by **@kiru.tech**. Not affiliated with Anthropic, Cloudflare, Together AI, or any of the authors above. Each linked project keeps its own upstream license.
