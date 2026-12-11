<#
.SYNOPSIS
  Applies the safe, reversible settings flips documented in README.md.
  Run PowerShell as Administrator. Undo any item by deleting the named value
  under the same registry key.
.EXAMPLE
  .\tweaks.ps1            # apply all
  .\tweaks.ps1 -WhatIf    # preview only
.NOTES
  Requires Windows 10/11. Classic context menu and End Task entries are
  Windows 11 only — the script skips them elsewhere.
#>
[CmdletBinding(SupportsShouldProcess = $true)]
param()

$ErrorActionPreference = 'Stop'
$isWin11 = [System.Environment]::OSVersion.Version.Build -ge 22000

function Set-Tweak {
    param([string]$Path, [string]$Name, $Value, [string]$Type = 'DWord', [string]$Label)
    if (-not (Test-Path $Path)) { New-Item -Path $Path -Force | Out-Null }
    if ($PSCmdlet.ShouldProcess("$Path\$Name = $Value", $Label)) {
        New-ItemProperty -Path $Path -Name $Name -Value $Value -PropertyType $Type -Force | Out-Null
        Write-Host "  [x] $Label" -ForegroundColor Green
    } else {
        Write-Host "  [preview] $Label" -ForegroundColor DarkGray
    }
}

Write-Host "Windows setup tweaks`n"

# 1. Show file extensions in Explorer
Set-Tweak 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' 'HideFileExt' 0 `
    -Label 'Show file extensions'

# 2. Classic right-click context menu (Windows 11)
if ($isWin11) {
    Set-Tweak 'HKCU:\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32' '(Default)' '' `
        -Type 'String' -Label 'Classic right-click menu (Win+r, restart Explorer to apply)'
}

# 3. End Task on taskbar right-click menu (Windows 11)
if ($isWin11) {
    Set-Tweak 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\TaskbarDeveloperSettings' 'TaskbarEndTask' 1 `
        -Label 'End Task on taskbar right-click'
}

# 4. No ads: advertising ID, tailored experiences, suggestions
Set-Tweak 'HKCU:\Software\Microsoft\Windows\CurrentVersion\AdvertisingInfo' 'Enabled' 0 `
    -Label 'Disable advertising ID'
Set-Tweak 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Privacy' 'TailoredExperiencesWithDiagnosticDataEnabled' 0 `
    -Label 'Disable tailored experiences'
Set-Tweak 'HKCU:\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager' 'SubscribedContent-338387Enabled' 0 `
    -Label 'Disable start-menu suggestions'
Set-Tweak 'HKCU:\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager' 'SubscribedContent-353694Enabled' 0 `
    -Label 'Disable lock-screen ads'
Set-Tweak 'HKCU:\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager' 'SubscribedContent-353696Enabled' 0 `
    -Label 'Disable tips & tricks'

# 5. No Widgets/news feed, no search highlights (Bing)
Set-Tweak 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' 'TaskbarDa' 0 `
    -Label 'Hide Widgets button'
Set-Tweak 'HKCU:\Software\Microsoft\Windows\CurrentVersion\SearchSettings' 'IsDynamicSearchBoxEnabled' 0 `
    -Label 'Disable search highlights'

Write-Host "`nDone. Explorer tweaks apply immediately; taskbar/context-menu changes may need a sign-out."
Write-Host 'Undo: delete the value named above under its key (regedit), or re-run on a fresh profile.'
