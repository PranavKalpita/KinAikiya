$ErrorActionPreference = 'Stop'
$src = "C:\agents_team_ws\Week-1_Foundations"
$dst = "C:\agents_team_ws\workspace"
$bak = "C:\agents_team_ws\backup_main"
New-Item -ItemType Directory -Force $bak, "$dst\.claude", "$dst\docs" | Out-Null
foreach ($f in 'README.md','.gitignore') {
  if (Test-Path "$dst\$f") { Copy-Item "$dst\$f" "$bak\$f" -Force; "Backed up $f" }
}
Copy-Item "$src\.claude\settings.json" "$dst\.claude\" -Force
Copy-Item "$src\.gitignore","$src\README.md" $dst -Force
Copy-Item "$src\docs\BRIEF.md","$src\docs\STATUS.md" "$dst\docs\" -Force
"OK"
