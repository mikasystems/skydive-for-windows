<#
.SYNOPSIS
  Installs Skydive for Windows: 6 Computer Use skills for Codex, an AGENTS.md
  rules block, ready-made prompts and a test spreadsheet.

.DESCRIPTION
  - Skills go to  $HOME\.agents\skills  (Codex's user skill folder).
  - Your work folder (default $HOME\Documents\computer-use) gets:
      AGENTS.md   the rules block between two markers. Your own lines stay.
      prompts\    copy-paste prompts
      examples\   expenses.xlsx with 12 hidden problems + answer key
  Running it twice changes nothing. uninstall.ps1 removes what it added.
  Nothing is downloaded or sent anywhere when you run it from a local copy.

.EXAMPLE
  .\install.ps1
  .\install.ps1 -Folder "D:\ai-tasks"
#>
[CmdletBinding()]
param(
  [string]$Folder    = (Join-Path $HOME 'Documents\computer-use'),
  [string]$SkillsDir = (Join-Path $HOME '.agents\skills'),
  [switch]$Quiet
)

$ErrorActionPreference = 'Stop'
$Repo   = 'mikasystems/skydive-for-windows'   # used only by the one-line install
$Start  = '<!-- skydive-for-windows:start -->'
$End    = '<!-- skydive-for-windows:end -->'
$Utf8   = New-Object System.Text.UTF8Encoding($false)

function Say([string]$Text) { if (-not $Quiet) { Write-Host $Text } }

# --- Find the repo files. If this script was piped from the web, fetch the zip.
$Src = $PSScriptRoot
$Tmp = $null
if (-not $Src -or -not (Test-Path (Join-Path $Src 'skills'))) {
  $Tmp = Join-Path ([IO.Path]::GetTempPath()) ('skydive-for-windows-' + [guid]::NewGuid().ToString('N'))
  New-Item -ItemType Directory -Path $Tmp | Out-Null
  $Zip = Join-Path $Tmp 'repo.zip'
  Say "Downloading github.com/$Repo ..."
  [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
  Invoke-WebRequest -UseBasicParsing -Uri "https://github.com/$Repo/archive/refs/heads/main.zip" -OutFile $Zip
  Expand-Archive -Path $Zip -DestinationPath $Tmp -Force
  $Src = (Get-ChildItem -Path $Tmp -Directory | Select-Object -First 1).FullName
}

try {
  # --- 1. Skills
  New-Item -ItemType Directory -Force -Path $SkillsDir | Out-Null
  $Skills = Get-ChildItem -Path (Join-Path $Src 'skills') -Directory
  foreach ($s in $Skills) {
    $dest = Join-Path $SkillsDir $s.Name
    if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
    Copy-Item -Recurse -Path $s.FullName -Destination $dest
  }
  Say ("Skills:   {0} installed to {1}" -f $Skills.Count, $SkillsDir)

  # --- 2. Work folder
  New-Item -ItemType Directory -Force -Path $Folder | Out-Null

  # --- 3. AGENTS.md: replace our block, keep everything else
  $Block = [IO.File]::ReadAllText((Join-Path $Src 'AGENTS.md'), $Utf8).Trim()
  $Agents = Join-Path $Folder 'AGENTS.md'
  if (Test-Path $Agents) {
    $Old = [IO.File]::ReadAllText($Agents, $Utf8)
    $Pattern = [regex]::Escape($Start) + '[\s\S]*?' + [regex]::Escape($End)
    if ([regex]::IsMatch($Old, $Pattern)) {
      $New = [regex]::Replace($Old, $Pattern, { param($m) $Block })
    } else {
      $New = $Old.TrimEnd() + "`r`n`r`n" + $Block + "`r`n"
    }
  } else {
    $New = $Block + "`r`n"
  }
  [IO.File]::WriteAllText($Agents, $New, $Utf8)
  Say "Rules:    $Agents"

  # --- 4. Prompts and the test spreadsheet (never overwrite your edits)
  foreach ($dir in @('prompts', 'examples')) {
    $to = Join-Path $Folder $dir
    New-Item -ItemType Directory -Force -Path $to | Out-Null
    foreach ($f in Get-ChildItem -Path (Join-Path $Src $dir) -File) {
      $target = Join-Path $to $f.Name
      if (-not (Test-Path $target)) { Copy-Item -Path $f.FullName -Destination $target }
    }
  }
  Say "Prompts:  $(Join-Path $Folder 'prompts')"
  Say "Test:     $(Join-Path $Folder 'examples\expenses.xlsx')"

  Say ''
  Say 'Next:'
  Say '  1. ChatGPT desktop app -> Settings -> Computer use -> turn on Any App'
  Say "  2. In Codex, open $Folder as your project"
  Say '  3. Type  $computer-setup  and follow it'
}
finally {
  if ($Tmp -and (Test-Path $Tmp)) { Remove-Item -Recurse -Force $Tmp }
}
