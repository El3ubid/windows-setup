<#
.SYNOPSIS
  Installs the replacement stack from README.md via winget.
.PARAMETER DevTools
  Also install the optional developer tools (Git, GitHub CLI, Rustup, Bun,
  OpenCode, superfile).
.EXAMPLE
  .\install.ps1
  .\install.ps1 -DevTools
#>
[CmdletBinding()]
param([switch]$DevTools)

$ErrorActionPreference = 'Stop'

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Host "winget not found. Install 'App Installer' from the Microsoft Store, then re-run." -ForegroundColor Red
    exit 1
}

# Core replacements for Windows defaults (see README.md)
$core = @(
    'Brave.Brave'                      # browser (Edge)
    'Microsoft.PowerShell'             # PowerShell 7 (replaces 5.1)
    'Notepad++.Notepad++'              # text editor (Notepad)
    'Google.Antigravity'               # code editor
    'M2Team.NanaZip'                   # archives (Explorer ZIP)
    'DuongDieuPhap.ImageGlass'         # image viewer (Photos)
    'shinchiro.mpv'                    # video player (Media Player)
    'Flow-Launcher.Flow-Launcher'      # launcher (Windows Search)
    'amir1376.ABDownloadManager'       # downloads
    'LocalSend.LocalSend'              # file sharing (Nearby Share)
    'Nextcloud.NextcloudDesktop'       # cloud sync (OneDrive)
    'Klocman.BulkCrapUninstaller'      # bulk uninstaller
    'Devolutions.UniGetUI'             # app updater GUI
    'ch.LosslessCut'                   # video trimming (Clipchamp)
    'OBSProject.OBSStudio'             # recording/streaming (Game Bar)
    'Parsec.Parsec'                    # remote access (Remote Desktop)
    'RamenSoftware.Windhawk'           # Explorer/taskbar mods
    'AntibodySoftware.WizTree'         # disk space usage (Storage settings)
)

$devToolIds = @(
    'Git.Git'
    'GitHub.cli'
    'Rustlang.Rustup'
    'Oven-sh.Bun'
    'Anomaly.OpenCode'
    'yorukot.superfile'
)

$apps = $core + $(if ($DevTools) { $devToolIds })

foreach ($id in $apps) {
    Write-Host "Installing $id ..." -ForegroundColor Cyan
    winget install --exact --id $id --accept-package-agreements --accept-source-agreements --silent --disable-interactivity 2>$null | Out-Null
    if ($LASTEXITCODE -ne 0) {
        Write-Host "  skipped/failed ($id, exit $LASTEXITCODE) - already installed or needs a reboot." -ForegroundColor Yellow
    }
}

Write-Host "`nDone. Not in winget: FXCalc (calculator/converter) - download the exe:" -ForegroundColor Green
Write-Host "  https://github.com/El3ubid/fxcalc/releases/latest"
Write-Host "Then run .\tweaks.ps1 for the settings flips."
