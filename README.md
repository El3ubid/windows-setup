# Perfect Windows Setup

Apps I use in place of the Windows defaults, with scripts to install them and change a few settings.

## Install Windows first

Making a bootable Windows USB with Rufus: [Wispy Docs Windows guide](https://wispydocs.pages.dev/windows/) — editions, clean installation and Rufus options.

**Quick start** (fresh Windows):

```powershell
git clone https://github.com/El3ubid/windows-setup.git
cd windows-setup
.\install.ps1            # core replacements
.\install.ps1 -DevTools  # core + developer tools
.\tweaks.ps1             # settings changes, listed below
```

Requires [winget](https://learn.microsoft.com/windows/package-manager/winget/) (built into Windows 11; on Windows 10 install "App Installer" from the Microsoft Store). Winget package IDs are in `install.ps1`.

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
| Browser downloads | [**AB Download Manager**](https://github.com/amir1376/ABDownloadManager) | Resumable downloads with queues and speed limits. |
| Nearby Share | [**LocalSend**](https://localsend.org) | Sends files between Windows, Android, iOS, Linux and macOS over the local network. |
| OneDrive | [**Nextcloud**](https://nextcloud.com) | Syncs files to your own Nextcloud server, or a hosted one. |
| Settings → Apps | [**Bulk Crap Uninstaller**](https://github.com/Klocman/Bulk-Crap-Uninstaller) + [**UniGetUI**](https://github.com/Devolutions/UniGetUI) | Bulk silent uninstall. One window to update apps from winget, Scoop and Chocolatey. |
| Clipchamp | [**LosslessCut**](https://losslesscut.com) | Trims video without re-encoding. |
| Game Bar recorder | [**OBS Studio**](https://obsproject.com) | Recording and streaming controls that Game Bar does not have. |
| Remote Desktop | [**Parsec**](https://parsec.app) | Remote access and game streaming from another PC or a phone. |
| Explorer tweaks | [**Windhawk**](https://windhawk.net) | Small mods for the taskbar, Explorer and start menu. Each mod can be turned off. |
| Storage settings | [**WizTree**](https://diskanalyzer.com) | Shows which folders use disk space, read from NTFS metadata. |

## Developer tools (optional, `-DevTools`)

| Tool | Why |
|---|---|
| [**Git**](https://git-scm.com) | Version control. |
| [**GitHub CLI**](https://cli.github.com) | Issues, PRs and releases from the terminal. |
| [**Rustup**](https://rustup.rs) | Rust toolchain manager. |
| [**Bun**](https://bun.sh) | JavaScript runtime and package manager. |
| [**OpenCode**](https://opencode.ai) | AI coding agent that runs in the terminal. |
| [**superfile**](https://github.com/yorukot/superfile) | File manager for the terminal. |

## Settings to flip (`tweaks.ps1`)

Registry values the script writes, listed here so you can read them before running it:

1. **Show file extensions** in Explorer
2. **Classic right-click menu** on Windows 11
3. **End Task** in the taskbar right-click menu on Windows 11
4. **Advertising and suggestions off**: advertising ID, tailored experiences, start-menu and lock-screen suggestions, tips
5. **Widgets and search highlights off**: hides the Widgets button and turns off Bing highlights in Search

To undo a tweak, delete the value named in `tweaks.ps1` under the same key. The script writes only the values listed in the file.

## Notes

- This list comes from my Windows 11 PC (Ryzen, NVIDIA), checked against a Bulk Crap Uninstaller export on 2026-12-11. Remove rows you do not want; the app list is at the top of `install.ps1`.
- Apps install through winget and uninstall from Settings or Bulk Crap Uninstaller.
- FXCalc is my own project. Windhawk mods are third-party scripts; read a mod before enabling it.

## License

MIT. See `LICENSE`.
