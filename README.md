# Perfect Windows Setup

My personal replacement stack for Windows defaults — lighter, faster, no account, no ads.
Not bloatware in reverse: every app here replaces something Windows ships, or fills a gap it left.

**Quick start** (fresh Windows):

```powershell
git clone https://github.com/El3ubid/windows-setup.git
cd windows-setup
.\install.ps1            # core replacements
.\install.ps1 -DevTools  # core + developer tools
.\tweaks.ps1             # safe settings flips (see below)
```

Requires [winget](https://learn.microsoft.com/windows/package-manager/winget/) (built into Windows 11; on Windows 10 install "App Installer" from the Microsoft Store).

## Replace the defaults

| Windows default | Replace with | Why |
|---|---|---|
| Edge | **Brave** (`Brave.Brave`) — alt: Firefox | No Microsoft account push, built-in tracking/ad blocking. Firefox if you want non-Chromium. |
| Console host + PowerShell 5.1 | **Windows Terminal** (`Microsoft.WindowsTerminal`) + **PowerShell 7** (`Microsoft.PowerShell`) | Tabs, GPU rendering, modern shell. 5.1 stays for compat. |
| Notepad | **Notepad++** (`Notepad++.Notepad++`), **VS Code** (`Microsoft.VisualStudioCode`) for projects | Syntax highlighting, encoding handling. |
| Explorer ZIP folders | **NanaZip** (`M2Team.NanaZip`) + **7-Zip** (`7zip.7zip`) | Modern right-click menu, every archive format. |
| Photos | **ImageGlass** (`DuongDieuPhap.ImageGlass`) | Instant launch, opens RAW/HEIC/AVIF/WebP, no cloud nags. |
| Media Player / Films & TV | **mpv** (`shinchiro.mpv`) — alt: **VLC** (`VideoLAN.VLC`) | mpv: tiny, keyboard-driven. VLC: plays anything with a GUI. |
| Edge PDF viewer | **SumatraPDF** (`SumatraPDF.SumatraPDF`) | Opens in ~100 ms, remembers position, no UI chrome. |
| Windows Calculator | **[FXCalc](https://github.com/El3ubid/fxcalc/releases)** | Offline calculator + converter, 165 currencies bundled. My own app — portable exe, no winget package yet. |
| Windows Search | **Flow Launcher** (`Flow-Launcher.Flow-Launcher`) + **Everything** (`voidtools.Everything`) | Launcher for apps/commands, Everything finds any file instantly. |
| Snipping Tool | **ShareX** (`ShareX.ShareX`) | Region/GIF/scrolling capture, annotations, OCR, auto-upload. |
| — (nothing) | **PowerToys** (`Microsoft.PowerToys`) | FancyZones window tiling, Always on Top, image resizer, text extractor. |
| Browser downloads | **AB Download Manager** (`amir1376.ABDownloadManager`) | Resume, speed limits, queues. Optional. |
| Nearby Share | **LocalSend** (`LocalSend.LocalSend`) | Windows ⇄ Android/iOS/Linux/macOS, no account, no cloud. |
| Settings → Apps | **Bulk Crap Uninstaller** (`Klocman.BulkCrapUninstaller`) + **UniGetUI** (`Devolutions.UniGetUI`) | Bulk silent uninstall; one GUI to update winget/Scoop/Chocolatey apps. |
| Clipchamp | **LosslessCut** (`ch.LosslessCut`) | Trim video without re-encoding — lossless and instant. |
| Game Bar recorder | **OBS Studio** (`OBSProject.OBSStudio`) | Real recording/streaming control. |
| Explorer tweaks | **Windhawk** (`RamenSoftware.Windhawk`) | Small, reversible mods: taskbar, Explorer, start menu. |

## Developer tools (optional, `-DevTools`)

| Tool | Winget ID | Why |
|---|---|---|
| Git | `Git.Git` | Version control. |
| GitHub CLI | `GitHub.cli` | Issues, PRs and releases from the terminal. |
| Rustup | `Rustlang.Rustup` | Rust toolchain manager. |
| superfile | `yorukot.superfile` | Terminal file manager (TUI), for the keyboard-first. |

## Settings to flip (`tweaks.ps1`)

Safe, documented, reversible registry settings — the script prints each one before applying:

1. **Show file extensions** in Explorer (stop guessing what `photo.jpg.exe` is).
2. **Classic right-click menu** on Windows 11 (the full menu, no extra click).
3. **End Task** on the taskbar right-click menu (kill a frozen app without Task Manager).
4. **No ads**: disable advertising ID, "tailored experiences", and lock-screen/start suggestions.
5. **NoWidgets/news feed** on the taskbar + no search highlights (Bing) in Search.

To undo any tweak: delete the value named in `tweaks.ps1` under the same key, or re-run with a fresh user profile. Nothing here touches drivers, updates, or security features.

## Honest notes

- This is one person's setup (Ryzen + NVIDIA, Windows 11), generalised. Skip rows you disagree with — `install.ps1` has the list at the top, edit to taste.
- Everything installs via winget and uninstalls cleanly from Settings/Bulk Crap Uninstaller.
- FXCalc and Windhawk mods are the only non-default philosophies here: FXCalc is my own project; Windhawk mods are community scripts — read before enabling.

## License

MIT — tweak it, fork it, make it yours.
