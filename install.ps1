<#
.SYNOPSIS
  Installs the replacement stack from README.md via winget.
.PARAMETER DevTools
  Also install the optional developer tools (Git, GitHub CLI, Rustup, superfile).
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
    'Microsoft.WindowsTerminal'        # terminal
    'Microsoft.PowerShell'             # PowerShell 7 (replaces 5.1)
    'Notepad++.Notepad++'              # text editor (Notepad)
    'Microsoft.VisualStudioCode'       # code editor
    'M2Team.NanaZip'                   # archives (Explorer ZIP)
    '7zip.7zip'                        # archives (any format)
    'DuongDieuPhap.ImageGlass'         # image viewer (Photos)
    'shinchiro.mpv'                    # video player (Media Player)
    'VideoLAN.VLC'                     # video player alt (GUI, plays anything)
    'SumatraPDF.SumatraPDF'            # PDF viewer (Edge)
    'Flow-Launcher.Flow-Launcher'      # launcher (Windows Search)
    'voidtools.Everything'             # instant file search
    'ShareX.ShareX'                    # screenshots (Snipping Tool)
    'Microsoft.PowerToys'              # window management and utilities
    'amir1376.ABDownloadManager'       # downloads
    'LocalSend.LocalSend'              # file sharing (Nearby Share)
    'Klocman.BulkCrapUninstaller'      # bulk uninstaller
    'Devolutions.UniGetUI'             # app updater GUI
    'ch.LosslessCut'                   # video trimming (Clipchamp)
    'OBSProject.OBSStudio'             # recording/streaming (Game Bar)
    'RamenSoftware.Windhawk'           # Explorer/taskbar mods
)

$devTools = @(
    'Git.Git'
    'GitHub.cli'
    'Rustlang.Rustup'
    'yorukot.superfile'
)

$apps = $core + $(if ($DevTools) { $devTools })

foreach ($id in $apps) {
    Write-Host "Installing $id ..." -ForegroundColor Cyan
    winget install --exact --id $id --accept-package-agreements --accept-source-agreements --silent --disable-interactivity 2>$null | Out-Null
    if ($LASTEXITCODE -ne 0) {
        Write-Host "  skipped/failed ($id, exit $LASTEXITCODE) - already installed or needs a reboot." -ForegroundColor Yellow
    }
}

Write-Host "`nDone. Not in winget: FXCalc (calculator/converter) - grab the exe:" -ForegroundColor Green
Write-Host "  https://github.com/El3ubid/fxcalc/releases/latest"
Write-Host "Then run .\tweaks.ps1 for the settings flips."
