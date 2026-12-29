$ErrorActionPreference = "Stop"

Write-Host "=== 5 Free Claude Skills Installer (@kiru.tech) ==="
Write-Host "Select skills (space-separated numbers, or 'all'):"
Write-Host "  1) Matt Pocock's Skills  (claude plugin install / npx skills add)"
Write-Host "  2) Ponytail              (prints exact 2 Claude Code /plugin commands)"
Write-Host "  3) Impeccable            (npx impeccable install - runs in current project folder)"
Write-Host "  4) Cloudflare Audit      (clones cloudflare/security-audit-skill into ~/.claude/skills/security-audit)"
Write-Host "  5) Hallmark              (npx skills add nutlope/hallmark -g)"
Write-Host ""
$raw = Read-Host "Selection [e.g. 1 5 or all]"
if ($raw.Trim().ToLower() -eq "all") {
  $picks = @("1","2","3","4","5")
} else {
  $picks = $raw.Trim().Split(" ", [System.StringSplitOptions]::RemoveEmptyEntries)
}

foreach ($p in $picks) {
  switch ($p) {
    "1" {
      if (Get-Command claude -ErrorAction SilentlyContinue) {
        claude plugin install mattpocock-skills@claude-plugins-official
      } else {
        npx skills@latest add mattpocock/skills
      }
    }
    "2" {
      Write-Host ""
      Write-Host "[Ponytail] Run these two prompts inside Claude Code:"
      Write-Host "  /plugin marketplace add DietrichGebert/ponytail"
      Write-Host "  /plugin install ponytail@ponytail"
      Write-Host ""
    }
    "3" {
      npx impeccable install
    }
    "4" {
      $srcDir = Join-Path $HOME "src\security-audit-skill"
      $dstDir = Join-Path $HOME ".claude\skills\security-audit"
      New-Item -ItemType Directory -Force -Path (Join-Path $HOME "src") | Out-Null
      New-Item -ItemType Directory -Force -Path (Join-Path $HOME ".claude\skills") | Out-Null
      if (Test-Path (Join-Path $srcDir ".git")) {
        git -C $srcDir pull --ff-only
      } else {
        git clone https://github.com/cloudflare/security-audit-skill.git $srcDir
      }
      if (Test-Path $dstDir) { Remove-Item -Recurse -Force $dstDir }
      Copy-Item -Recurse -Force (Join-Path $srcDir "skills\security-audit") $dstDir
      Write-Host "[Cloudflare] Installed to $dstDir (run audits in Docker outside the target repo)."
    }
    "5" {
      npx skills add nutlope/hallmark -g
    }
    default {
      Write-Host "Skipping unknown selection: $p"
    }
  }
}

Write-Host ""
Write-Host "Done. Start a new Claude Code session to load installed skills."
