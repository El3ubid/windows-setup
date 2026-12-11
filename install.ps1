<#
.SYNOPSIS
  Installs the replacement stack from README.md via winget.
.PARAMETER DevTools
  Also install the optional developer tools (Git, GitHub CLI, Rustup, superfile).
.PARAMETER Extras
  Also install the optional extras from README.md (WizTree, Ditto, Proton Pass,
  Autoruns, qBittorrent, LibreOffice, calibre, Krita).
.EXAMPLE
  .\install.ps1
  .\install.ps1 -DevTools
  .\install.ps1 -Extras
#>
[CmdletBinding()]
param([switch]$DevTools, [switch]$Extras)

$ErrorActionPreference = 'Stop'

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Host "winget not found. Install 'App Installer' from the Microsoft Store, then re-run." -ForegroundColor Red
    exit 1
}

# Core replacements for Windows defaults (see README.md)
$core = @(
    'Brave.Brave'                      # browser (Edge)
    'Mozilla.Thunderbird'              # mail and calendar
    'Microsoft.WindowsTerminal'        # terminal
    'Microsoft.PowerShell'             # PowerShell 7 (replaces 5.1)
    'Notepad++.Notepad++'              # text editor (Notepad)
    'Microsoft.VisualStudioCode'       # code editor
    'FilesCommunity.Files'             # file manager (Explorer)
    'M2Team.NanaZip'                   # archives (Explorer ZIP)
    '7zip.7zip'                        # archives (any format)
    'DuongDieuPhap.ImageGlass'         # image viewer (Photos)
    'dotPDN.PaintDotNet'               # image editor (Paint)
    'shinchiro.mpv'                    # video player (Media Player)
    'VideoLAN.VLC'                     # video player alt (GUI)
    'Audacity.Audacity'                # audio recorder/editor (Voice Recorder)
    'SumatraPDF.SumatraPDF'            # PDF viewer (Edge)
    'Flow-Launcher.Flow-Launcher'      # launcher (Windows Search)
    'voidtools.Everything'             # filename search
    'ShareX.ShareX'                    # screenshots (Snipping Tool)
    'Microsoft.PowerToys'              # window management and utilities
    'amir1376.ABDownloadManager'       # downloads
    'LocalSend.LocalSend'              # file sharing (Nearby Share)
    'Klocman.BulkCrapUninstaller'      # bulk uninstaller
    'Devolutions.UniGetUI'             # app updater GUI
    'WinsiderSS.SystemInformer'        # Task Manager replacement
    'ch.LosslessCut'                   # video trimming (Clipchamp)
    'OBSProject.OBSStudio'             # recording/streaming (Game Bar)
    'RamenSoftware.Windhawk'           # Explorer/taskbar mods
)

$devToolIds = @(
    'Git.Git'
    'GitHub.cli'
    'Rustlang.Rustup'
    'yorukot.superfile'
)

$extraIds = @(
    'AntibodySoftware.WizTree'
    'Ditto.Ditto'
    'Proton.ProtonPass'
    'Microsoft.Sysinternals.Autoruns'
    'qBittorrent.qBittorrent'
    'TheDocumentFoundation.LibreOffice'
    'calibre.calibre'
    'KDE.Krita'
)

$apps = $core + $(if ($DevTools) { $devToolIds }) + $(if ($Extras) { $extraIds })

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
