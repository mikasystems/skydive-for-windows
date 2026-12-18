# Plain PowerShell tests, no extra modules. Runs in a temp folder, never in your real HOME.
# Usage:  powershell -ExecutionPolicy Bypass -File tests\install.tests.ps1

$ErrorActionPreference = 'Stop'
$Root   = Split-Path -Parent $PSScriptRoot
$Sandbox = Join-Path ([IO.Path]::GetTempPath()) ('sfw-test-' + [guid]::NewGuid().ToString('N'))
$Folder = Join-Path $Sandbox 'work'
$Skills = Join-Path $Sandbox 'skills'
$Utf8   = New-Object System.Text.UTF8Encoding($false)
$script:Failed = 0

function Check([string]$Name, [bool]$Ok) {
  if ($Ok) { Write-Host "  ok    $Name" } else { Write-Host "  FAIL  $Name" -ForegroundColor Red; $script:Failed++ }
}
function Install   { & (Join-Path $Root 'install.ps1')   -Folder $Folder -SkillsDir $Skills -Quiet }
function Uninstall { & (Join-Path $Root 'uninstall.ps1') -Folder $Folder -SkillsDir $Skills -Quiet }
function Agents    { [IO.File]::ReadAllText((Join-Path $Folder 'AGENTS.md'), $Utf8) }
function Count([string]$Text, [string]$Needle) { ([regex]::Matches($Text, [regex]::Escape($Needle))).Count }

try {
  Write-Host 'Skill files'
  foreach ($d in Get-ChildItem (Join-Path $Root 'skills') -Directory) {
    $md = Join-Path $d.FullName 'SKILL.md'
    $text = if (Test-Path $md) { [IO.File]::ReadAllText($md, $Utf8) } else { '' }
    Check "$($d.Name) has SKILL.md"           ($text.Length -gt 0)
    Check "$($d.Name) name matches folder"    ($text -match "(?m)^name:\s*$([regex]::Escape($d.Name))\s*$")
    Check "$($d.Name) has a description"      ($text -match '(?m)^description:\s*\S')
  }

  Write-Host 'Fresh install'
  Install
  Check '6 skills installed'                   ((Get-ChildItem $Skills -Directory).Count -eq 6)
  Check 'AGENTS.md created with one block'     ((Count (Agents) '<!-- skydive-for-windows:start -->') -eq 1)
  Check 'prompts copied'                       ((Get-ChildItem (Join-Path $Folder 'prompts') -File).Count -ge 9)
  Check 'test spreadsheet copied'              (Test-Path (Join-Path $Folder 'examples\expenses.xlsx'))

  Write-Host 'Second install changes nothing'
  $before = Agents
  Install
  Check 'AGENTS.md identical'                  ((Agents) -eq $before)
  Check 'still one block'                      ((Count (Agents) '<!-- skydive-for-windows:start -->') -eq 1)

  Write-Host 'Your own lines survive'
  Remove-Item -Recurse -Force $Folder
  New-Item -ItemType Directory -Path $Folder | Out-Null
  [IO.File]::WriteAllText((Join-Path $Folder 'AGENTS.md'), "# My rules`r`n- answer in German`r`n", $Utf8)
  $edited = Join-Path $Folder 'prompts\00-test.txt'
  Install
  [IO.File]::WriteAllText($edited, 'my own version', $Utf8)
  Install
  Check 'own rule kept after install'          ((Agents) -match 'answer in German')
  Check 'block added once'                     ((Count (Agents) '<!-- skydive-for-windows:start -->') -eq 1)
  Check 'edited prompt not overwritten'        ([IO.File]::ReadAllText($edited, $Utf8) -eq 'my own version')

  Write-Host 'Uninstall'
  [IO.File]::WriteAllText((Join-Path $Folder 'examples\expenses_clean.xlsx'), 'user result', $Utf8)
  Uninstall
  Check 'skills removed'                       (-not (Get-ChildItem $Skills -Directory -ErrorAction SilentlyContinue))
  Check 'block removed'                        (-not ((Agents) -match 'skydive-for-windows'))
  Check 'own rule kept after uninstall'        ((Agents) -match 'answer in German')
  Check 'edited prompt kept'                   (Test-Path $edited)
  Check 'unchanged prompt removed'             (-not (Test-Path (Join-Path $Folder 'prompts\04-sort-downloads.txt')))
  Check 'user result kept'                     (Test-Path (Join-Path $Folder 'examples\expenses_clean.xlsx'))

  Write-Host 'Uninstall on a fresh install leaves nothing'
  Remove-Item -Recurse -Force $Folder
  Install
  Uninstall
  Check 'AGENTS.md gone'                       (-not (Test-Path (Join-Path $Folder 'AGENTS.md')))
  Check 'prompts folder gone'                  (-not (Test-Path (Join-Path $Folder 'prompts')))
}
finally {
  if (Test-Path $Sandbox) { Remove-Item -Recurse -Force $Sandbox }
}

if ($script:Failed -gt 0) { Write-Host "$script:Failed failed" -ForegroundColor Red; exit 1 }
Write-Host 'All tests passed'
