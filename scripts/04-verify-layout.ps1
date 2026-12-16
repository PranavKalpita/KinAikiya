$dst = "C:\agents_team_ws\workspace"
$expected = @(
 'CLAUDE.md','README.md','.gitignore',
 '.claude\settings.json',
 '.claude\agents\backend-dev.md','.claude\agents\code-reviewer.md',
 '.claude\commands\new-slice.md','.claude\commands\review-slice.md',
 '.claude\skills\dotnet-clean-arch-slices\SKILL.md','.claude\skills\efcore-sqlite\SKILL.md',
 '.claude\skills\indian-finance-domain\SKILL.md','.claude\skills\review-checklist\SKILL.md',
 '.claude\skills\statement-ingestion\SKILL.md',
 'docs\BRIEF.md','docs\STATUS.md','docs\PLAN.md','docs\weekly\START_HERE_WEEK_2.md','docs\specs'
)
$missing = $expected | Where-Object { -not (Test-Path "$dst\$_") }
if ($missing) { "MISSING:"; $missing } else { "All $($expected.Count) items present. OK" }
