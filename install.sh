#!/usr/bin/env bash
set -euo pipefail

echo "=== 5 Free Claude Skills Installer (@kiru.tech) ==="
echo "Select CLI-installable skills (space-separated numbers, or 'all'):"
echo "  1) Matt Pocock's Skills  (claude plugin install mattpocock-skills@claude-plugins-official)"
echo "  2) Ponytail              (prints exact 2 Claude Code /plugin commands)"
echo "  3) Impeccable            (npx impeccable install — runs in current project folder)"
echo "  4) Cloudflare Audit      (clones cloudflare/security-audit-skill into ~/.claude/skills/security-audit)"
echo "  5) Hallmark              (npx skills add nutlope/hallmark -g)"
echo ""
read -r -p "Selection [e.g. 1 5 or all]: " picks

if [[ "${picks}" == "all" ]]; then
  picks="1 2 3 4 5"
fi

for p in ${picks}; do
  case "$p" in
    1)
      if command -v claude >/dev/null 2>&1; then
        claude plugin install mattpocock-skills@claude-plugins-official
      else
        npx skills@latest add mattpocock/skills
      fi
      ;;
    2)
      echo ""
      echo "[Ponytail] Run these two prompts inside Claude Code:"
      echo "  /plugin marketplace add DietrichGebert/ponytail"
      echo "  /plugin install ponytail@ponytail"
      echo ""
      ;;
    3)
      npx impeccable install
      ;;
    4)
      mkdir -p "$HOME/src" "$HOME/.claude/skills"
      if [[ -d "$HOME/src/security-audit-skill/.git" ]]; then
        git -C "$HOME/src/security-audit-skill" pull --ff-only
      else
        git clone https://github.com/cloudflare/security-audit-skill.git "$HOME/src/security-audit-skill"
      fi
      rm -rf "$HOME/.claude/skills/security-audit"
      cp -rL "$HOME/src/security-audit-skill/skills/security-audit" "$HOME/.claude/skills/security-audit"
      echo "[Cloudflare] Installed to ~/.claude/skills/security-audit (run audits in Docker outside the target repo)."
      ;;
    5)
      npx skills add nutlope/hallmark -g
      ;;
    *)
      echo "Skipping unknown selection: $p"
      ;;
  esac
done

echo ""
echo "Done. Start a new Claude Code session to load installed skills."
