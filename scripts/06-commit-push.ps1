param([Parameter(Mandatory)][string]$Name)
$ErrorActionPreference = 'Stop'
Set-Location C:\agents_team_ws\workspace
git checkout -b week2-start
if ($LASTEXITCODE) { throw "checkout failed" }
git add -A
git status --short
git commit -m "Week 2 start: scaffold + CLAUDE.md, no features"
if ($LASTEXITCODE) { throw "commit failed" }
git push -u origin week2-start
if ($LASTEXITCODE) { throw "push failed" }
git checkout -b "week2/$Name"
"On branch: $(git branch --show-current)"
