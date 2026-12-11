# Perfect Windows Setup

Apps I use in place of the Windows defaults, with scripts to install them and change a few settings.

**Quick start** (fresh Windows):

```powershell
git clone https://github.com/El3ubid/windows-setup.git
cd windows-setup
.\install.ps1            # core replacements
.\install.ps1 -DevTools  # core + developer tools
.\tweaks.ps1             # settings changes, listed below
```

Requires [winget](https://learn.microsoft.com/windows/package-manager/winget/) (built into Windows 11; on Windows 10 install "App Installer" from the Microsoft Store).

## Replace the defaults

| Windows default | Replace with | Why |
|---|---|---|
| Edge | **Brave** (`Brave.Brave`) — alt: Firefox | Blocks tracking and ads by default. No Microsoft account needed. Firefox is the non-Chromium option. |
| Console host + PowerShell 5.1 | **Windows Terminal** (`Microsoft.WindowsTerminal`) + **PowerShell 7** (`Microsoft.PowerShell`) | Tabs and panes in one window. PowerShell 7 is newer than 5.1; 5.1 stays installed for older scripts. |
| Notepad | **Notepad++** (`Notepad++.Notepad++`), **VS Code** (`Microsoft.VisualStudioCode`) for projects | Syntax highlighting and encoding detection. |
| Explorer ZIP folders | **NanaZip** (`M2Team.NanaZip`) + **7-Zip** (`7zip.7zip`) | NanaZip adds 7-Zip to the modern right-click menu. 7-Zip opens most archive formats. |
| Photos | **ImageGlass** (`DuongDieuPhap.ImageGlass`) | Opens RAW, HEIC, AVIF and WebP, with no account or cloud sync. |
| Media Player / Films & TV | **mpv** (`shinchiro.mpv`) — alt: **VLC** (`VideoLAN.VLC`) | mpv: small and keyboard-driven, no GUI. VLC: GUI player with wide codec support. |
| Edge PDF viewer | **SumatraPDF** (`SumatraPDF.SumatraPDF`) | Remembers your reading position and the last file opened. |
| Windows Calculator | **[FXCalc](https://github.com/El3ubid/fxcalc/releases)** | Offline calculator and currency converter, 165 currencies bundled. My project; portable exe, not on winget yet. |
| Windows Search | **Flow Launcher** (`Flow-Launcher.Flow-Launcher`) + **Everything** (`voidtools.Everything`) | Flow Launcher opens apps and runs commands. Everything searches file names on local drives. |
| Snipping Tool | **ShareX** (`ShareX.ShareX`) | Region, GIF and scrolling capture, plus annotations and OCR. |
| — (nothing) | **PowerToys** (`Microsoft.PowerToys`) | FancyZones window tiling, Always on Top, image resizer, text extractor. |
| Browser downloads | **AB Download Manager** (`amir1376.ABDownloadManager`) | Resumable downloads with queues and speed limits. Optional. |
| Nearby Share | **LocalSend** (`LocalSend.LocalSend`) | Sends files between Windows, Android, iOS, Linux and macOS over the local network. |
| Settings → Apps | **Bulk Crap Uninstaller** (`Klocman.BulkCrapUninstaller`) + **UniGetUI** (`Devolutions.UniGetUI`) | Bulk silent uninstall. One window to update apps from winget, Scoop and Chocolatey. |
| Clipchamp | **LosslessCut** (`ch.LosslessCut`) | Trims video without re-encoding. |
| Game Bar recorder | **OBS Studio** (`OBSProject.OBSStudio`) | Recording and streaming controls that Game Bar does not have. |
| Explorer tweaks | **Windhawk** (`RamenSoftware.Windhawk`) | Small mods for the taskbar, Explorer and start menu. Each mod can be turned off. |

## Developer tools (optional, `-DevTools`)

| Tool | Winget ID | Why |
|---|---|---|
| Git | `Git.Git` | Version control. |
| GitHub CLI | `GitHub.cli` | Issues, PRs and releases from the terminal. |
| Rustup | `Rustlang.Rustup` | Rust toolchain manager. |
| superfile | `yorukot.superfile` | File manager for the terminal. |

## Settings to flip (`tweaks.ps1`)

Registry values the script writes, listed here so you can read them before running it:

1. **Show file extensions** in Explorer
2. **Classic right-click menu** on Windows 11
3. **End Task** in the taskbar right-click menu on Windows 11
4. **Advertising and suggestions off**: advertising ID, tailored experiences, start-menu and lock-screen suggestions, tips
5. **Widgets and search highlights off**: hides the Widgets button and turns off Bing highlights in Search

To undo a tweak, delete the value named in `tweaks.ps1` under the same key. The script writes only the values listed in the file.

## Notes

- This list comes from my Windows 11 PC (Ryzen, NVIDIA). Remove rows you do not want; the app list is at the top of `install.ps1`.
- Apps install through winget and uninstall from Settings or Bulk Crap Uninstaller.
- FXCalc is my own project. Windhawk mods are third-party scripts; read a mod before enabling it.

## License

MIT. See `LICENSE`.
