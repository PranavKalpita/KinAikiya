$ErrorActionPreference = 'Stop'
$src = "C:\agents_team_ws\Week-2_First_Slice"
$dst = "C:\agents_team_ws\workspace"
Copy-Item "$src\CLAUDE.md" $dst -Force
Copy-Item "$src\.claude\*" "$dst\.claude\" -Recurse -Force
New-Item -ItemType Directory -Force "$dst\docs\weekly","$dst\docs\specs" | Out-Null
Copy-Item "$src\docs\PLAN.md" "$dst\docs\" -Force
Copy-Item "$src\docs\weekly\START_HERE_WEEK_2.md" "$dst\docs\weekly\" -Force
Set-Location $dst
git status --short
"OK"
