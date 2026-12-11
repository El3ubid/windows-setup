# Perfect Windows Setup

Apps I use in place of the Windows defaults, and the settings I change after installing them.

## Install Windows first

Making a bootable Windows USB with Rufus: [Wispy Docs Windows guide](https://wispydocs.pages.dev/windows/) — editions, clean installation and Rufus options.

## Install the apps

In PowerShell, run the lines for the apps you want:

```powershell
winget install --exact --id Brave.Brave
winget install --exact --id Microsoft.PowerShell
winget install --exact --id Notepad++.Notepad++
winget install --exact --id Google.Antigravity
winget install --exact --id M2Team.NanaZip
winget install --exact --id DuongDieuPhap.ImageGlass
winget install --exact --id shinchiro.mpv
winget install --exact --id Flow-Launcher.Flow-Launcher
winget install --exact --id amir1376.ABDownloadManager
winget install --exact --id LocalSend.LocalSend
winget install --exact --id Nextcloud.NextcloudDesktop
winget install --exact --id Klocman.BulkCrapUninstaller
winget install --exact --id Devolutions.UniGetUI
winget install --exact --id ch.LosslessCut
winget install --exact --id OBSProject.OBSStudio
winget install --exact --id Parsec.Parsec
winget install --exact --id RamenSoftware.Windhawk
winget install --exact --id AntibodySoftware.WizTree
# Atomic Chat: install from https://atomic.chat
# FXCalc is not on winget: download the exe from https://github.com/El3ubid/fxcalc
```

Requires [winget](https://learn.microsoft.com/windows/package-manager/winget/) (built into Windows 11; on Windows 10 install "App Installer" from the Microsoft Store).

## Replace the defaults

| Windows default | Replace with | Why |
|---|---|---|
| Edge | [**Brave**](https://brave.com) | Blocks tracking and ads by default. No Microsoft account needed. |
| Windows PowerShell 5.1 | [**PowerShell 7**](https://github.com/PowerShell/PowerShell) | The current version. Installs side by side; 5.1 stays for older scripts. |
| Notepad | [**Notepad++**](https://notepad-plus-plus.org) for text, [**Antigravity**](https://antigravity.google) for code | Syntax highlighting and encoding detection. |
| Explorer ZIP folders | [**NanaZip**](https://github.com/M2Team/NanaZip) | Brings 7-Zip into the modern right-click menu. |
| Photos | [**ImageGlass**](https://imageglass.org) | Opens RAW, HEIC, AVIF and WebP, with no account or cloud sync. |
| Media Player / Films & TV | [**mpv**](https://mpv.io) | Small, keyboard-driven player with no GUI. |
| Windows Calculator | [**FXCalc**](https://github.com/El3ubid/fxcalc) | Offline calculator and currency converter, 165 currencies bundled. My project; portable exe, not on winget yet. |
| Windows Search | [**Flow Launcher**](https://github.com/Flow-Launcher/Flow.Launcher) | Launcher for apps, commands and files. |
| Copilot app | [**Atomic Chat**](https://atomic.chat) | Chat with local AI models on your own PC, with no cloud account. |
| Browser downloads | [**AB Download Manager**](https://github.com/amir1376/ABDownloadManager) | Resumable downloads with queues and speed limits. |
| Nearby Share | [**LocalSend**](https://localsend.org) | Sends files between Windows, Android, iOS, Linux and macOS over the local network. |
| OneDrive | [**Nextcloud**](https://nextcloud.com) | Syncs files to your own Nextcloud server, or a hosted one. |
| Settings → Apps | [**Bulk Crap Uninstaller**](https://github.com/Klocman/Bulk-Crap-Uninstaller) + [**UniGetUI**](https://github.com/Devolutions/UniGetUI) | Bulk silent uninstall. One window to update apps from winget, Scoop and Chocolatey. |
| Clipchamp | [**LosslessCut**](https://losslesscut.com) | Trims video without re-encoding. |
| Game Bar recorder | [**OBS Studio**](https://obsproject.com) | Recording and streaming controls that Game Bar does not have. |
| Remote Desktop | [**Parsec**](https://parsec.app) | Remote access and game streaming from another PC or a phone. |
| Explorer tweaks | [**Windhawk**](https://windhawk.net) | Small mods for the taskbar, Explorer and start menu. Each mod can be turned off. |
| Storage settings | [**WizTree**](https://diskanalyzer.com) | Shows which folders use disk space, read from NTFS metadata. |

## Developer tools (optional)

Same winget pattern:

```powershell
winget install --exact --id Git.Git
winget install --exact --id GitHub.cli
winget install --exact --id Rustlang.Rustup
winget install --exact --id Oven-sh.Bun
winget install --exact --id Anomaly.OpenCode
winget install --exact --id yorukot.superfile
```

| Tool | Why |
|---|---|
| [**Git**](https://git-scm.com) | Version control. |
| [**GitHub CLI**](https://cli.github.com) | Issues, PRs and releases from the terminal. |
| [**Rustup**](https://rustup.rs) | Rust toolchain manager. |
| [**Bun**](https://bun.sh) | JavaScript runtime and package manager. |
| [**OpenCode**](https://opencode.ai) | AI coding agent that runs in the terminal. |
| [**superfile**](https://github.com/yorukot/superfile) | File manager for the terminal. |

## Settings to flip

Change these after installing the apps:

1. **Show file extensions** in Explorer (View → Show → File name extensions)
2. **Classic right-click menu** on Windows 11 (Registry Editor: create an empty `InprocServer32` key under `HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}`)
3. **End Task** in the taskbar right-click menu on Windows 11 (Settings → System → For developers → End task)
4. **Advertising and suggestions off**: advertising ID, tailored experiences, start-menu and lock-screen suggestions, tips
5. **Widgets and search highlights off**: hides the Widgets button and turns off Bing highlights in Search

Each one can be changed back in Settings or Registry Editor.

## Notes

- This list comes from my Windows 11 PC (Ryzen, NVIDIA), checked against a Bulk Crap Uninstaller export on 2026-12-11. It is a guide, not a script: install only the rows you want.
- Apps install through winget and uninstall from Settings or Bulk Crap Uninstaller.
- FXCalc is my own project. Windhawk mods are third-party scripts; read a mod before enabling it.

## License

MIT. See `LICENSE`.
