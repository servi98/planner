$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
$icon = Join-Path $here 'planner.ico'

Write-Host ""
Write-Host "  If you have put the planner online, paste its address here."
Write-Host "  That is the version that syncs with your phone."
Write-Host "  Leave it blank to run the local copy in this folder instead."
Write-Host ""
$url = (Read-Host "  Address").Trim()

$candidates = @(
  "$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
  "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe",
  "$env:LOCALAPPDATA\Google\Chrome\Application\chrome.exe",
  "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe",
  "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe"
)
$browser = $candidates | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $browser) { Write-Host "  Could not find Chrome or Edge."; Read-Host "  Press Enter"; exit 1 }

if ($url) {
  if ($url -notmatch '^https?://') { $url = 'https://' + $url }
  $arguments = '--app="{0}" --window-size=1180,900' -f $url
} else {
  $html = Join-Path $here 'index.html'
  if (-not (Test-Path $html)) { Write-Host "  index.html is not in this folder."; Read-Host "  Press Enter"; exit 1 }
  $fileUrl = 'file:///' + ($html -replace '\\','/')
  $profileDir = Join-Path $here 'browser-profile'
  $arguments = '--app="{0}" --user-data-dir="{1}" --window-size=1180,900 --no-first-run --no-default-browser-check' -f $fileUrl, $profileDir
}

$shell = New-Object -ComObject WScript.Shell
foreach ($t in @((Join-Path $here 'Planner.lnk'), (Join-Path ([Environment]::GetFolderPath('Desktop')) 'Planner.lnk'))) {
  $lnk = $shell.CreateShortcut($t)
  $lnk.TargetPath       = $browser
  $lnk.Arguments        = $arguments
  $lnk.WorkingDirectory = $here
  $lnk.IconLocation     = "$icon,0"
  $lnk.Description      = 'Daily planner'
  $lnk.Save()
}

Write-Host ""
Write-Host "  Shortcut created here and on your desktop, using " -NoNewline
Write-Host (Split-Path -Leaf $browser)
if (-not $url) {
  Write-Host "  Running the local copy. It will not sync with your phone."
}
Write-Host "  Open it once, then right click the taskbar icon and choose Pin to taskbar."
Write-Host ""
Read-Host "  Press Enter to close"
