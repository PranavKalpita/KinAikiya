param([Parameter(Mandatory)][string]$RepoUrl)
$ErrorActionPreference = 'Stop'
Set-Location C:\agents_team_ws
if (Test-Path .\workspace) { throw "workspace already exists - remove or rename it first" }
git clone $RepoUrl workspace
if ($LASTEXITCODE) { throw "git clone failed" }
Set-Location .\workspace
"Branch: $(git branch --show-current)"
Get-ChildItem -Force | Where-Object Name -ne '.git' | Select-Object Name
"OK"
