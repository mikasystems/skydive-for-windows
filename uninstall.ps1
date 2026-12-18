<#
.SYNOPSIS
  Removes what install.ps1 added. Your own files and lines stay.

.DESCRIPTION
  - Deletes the 6 computer-* skills from $HOME\.agents\skills.
  - Removes the marked rules block from AGENTS.md. If nothing else is left
    in the file, the file is deleted.
  - Deletes the prompt and example files only if you never changed them.
    Files you created (like expenses_clean.xlsx) are never touched.
#>
[CmdletBinding()]
param(
  [string]$Folder    = (Join-Path $HOME 'Documents\computer-use'),
  [string]$SkillsDir = (Join-Path $HOME '.agents\skills'),
  [switch]$Quiet
)

$ErrorActionPreference = 'Stop'
$Start  = '<!-- skydive-for-windows:start -->'
$End    = '<!-- skydive-for-windows:end -->'
$Utf8   = New-Object System.Text.UTF8Encoding($false)
$Skills = @('computer-setup', 'computer-brief', 'computer-plan', 'computer-run', 'computer-check', 'computer-tasks')

function Say([string]$Text) { if (-not $Quiet) { Write-Host $Text } }

# --- 1. Skills
$removed = 0
foreach ($name in $Skills) {
  $p = Join-Path $SkillsDir $name
  if (Test-Path $p) { Remove-Item -Recurse -Force $p; $removed++ }
}
Say "Skills:   removed $removed"

# --- 2. AGENTS.md block
$Agents = Join-Path $Folder 'AGENTS.md'
if (Test-Path $Agents) {
  $Old = [IO.File]::ReadAllText($Agents, $Utf8)
  $Pattern = '(\r?\n)*' + [regex]::Escape($Start) + '[\s\S]*?' + [regex]::Escape($End) + '(\r?\n)*'
  $New = [regex]::Replace($Old, $Pattern, "`r`n").Trim()
  if ($New.Length -eq 0) {
    Remove-Item -Force $Agents
    Say "Rules:    removed $Agents"
  } else {
    [IO.File]::WriteAllText($Agents, $New + "`r`n", $Utf8)
    Say "Rules:    block removed, your lines kept in $Agents"
  }
}

# --- 3. Prompts and examples, only if unchanged
$Src = $PSScriptRoot
if ($Src -and (Test-Path (Join-Path $Src 'prompts'))) {
  foreach ($dir in @('prompts', 'examples')) {
    $to = Join-Path $Folder $dir
    if (-not (Test-Path $to)) { continue }
    foreach ($f in Get-ChildItem -Path (Join-Path $Src $dir) -File) {
      $target = Join-Path $to $f.Name
      if ((Test-Path $target) -and
          (Get-FileHash $target).Hash -eq (Get-FileHash $f.FullName).Hash) {
        Remove-Item -Force $target
      }
    }
    if (-not (Get-ChildItem -Path $to -Force)) { Remove-Item -Force $to }
  }
  Say 'Prompts:  removed the ones you never changed'
} else {
  Say "Prompts:  left in place. Delete $(Join-Path $Folder 'prompts') yourself if you want."
}

Say 'Done. Your work folder and your own files are still there.'
