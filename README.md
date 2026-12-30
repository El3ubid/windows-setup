# Perfect Windows Setup

Apps I use in place of the Windows defaults, and the settings I change after installing them.

## Install Windows first

Making a bootable Windows USB with Rufus: [Wispy Docs Windows guide](https://wispydocs.pages.dev/windows/) — editions, clean installation and Rufus options.

## Install the apps

In PowerShell, run the lines for the apps you want:

```powershell
winget install --exact --id Brave.Brave
winget install --exact --id Proton.ProtonPass
winget install --exact --id Microsoft.PowerShell
winget install --exact --id Kuddev.Pebrel
winget install --exact --id Notepad++.Notepad++
winget install --exact --id Google.Antigravity
winget install --exact --id M2Team.NanaZip
winget install --exact --id DuongDieuPhap.ImageGlass
winget install --exact --id shinchiro.mpv
winget install --exact --id Stremio.Stremio
winget install --exact --id Flow-Launcher.Flow-Launcher
winget install --exact --id amir1376.ABDownloadManager
winget install --exact --id LocalSend.LocalSend
winget install --exact --id Nextcloud.NextcloudDesktop
winget install --exact --id Klocman.BulkCrapUninstaller
winget install --exact --id Devolutions.UniGetUI
winget install --exact --id Ray-lea.Argus
winget install --exact --id ch.LosslessCut
winget install --exact --id OBSProject.OBSStudio
winget install --exact --id Parsec.Parsec
winget install --exact --id RamenSoftware.Windhawk
winget install --exact --id AntibodySoftware.WizTree
# Arke: download from https://github.com/Koimsurai/Arke
# Punktfunk: install the host/client from https://punktfunk.unom.io/en/
# Atomic Chat: install from https://atomic.chat
# FXCalc is not on winget: download the exe from https://github.com/El3ubid/fxcalc
# Ardia is not on winget: download from https://ardia.dev (Windows build is still nightly/alpha)
```

Requires [winget](https://learn.microsoft.com/windows/package-manager/winget/) (built into Windows 11; on Windows 10 install "App Installer" from the Microsoft Store).

If the first line asks you to agree to winget's source terms, type `Y` and press Enter. Later, `winget upgrade --all` updates everything installed by winget.

## Replace the defaults

| Windows default | Replace with | Why |
|---|---|---|
| Edge | [**Brave**](https://brave.com) — alt: [**Ardia**](https://ardia.dev) | Brave blocks tracking and ads by default, no Microsoft account needed. Ardia has sidebar tabs, split view and workspaces with no account, but its Windows build is still nightly with some broken settings — it runs much better on Linux/macOS. |
| Windows PowerShell 5.1 | [**PowerShell 7**](https://github.com/PowerShell/PowerShell) | The current version. Installs side by side; 5.1 stays for older scripts. |
| Windows Terminal / Console | [**Pebrel**](https://github.com/Kuddev/pebrel) | Terminal with sessions that stay alive after the window closes, and a sidebar for AI tools like OpenCode. |
| Notepad | [**Notepad++**](https://notepad-plus-plus.org) for text, [**Antigravity**](https://antigravity.google) for code | Syntax highlighting and encoding detection. |
| Explorer | [**Arke**](https://github.com/Koimsurai/Arke) | Rust and GPUI file explorer, made to open folders fast. |
| Explorer ZIP folders | [**NanaZip**](https://github.com/M2Team/NanaZip) | Brings 7-Zip into the modern right-click menu. |
| Photos | [**ImageGlass**](https://imageglass.org) | Opens RAW, HEIC, AVIF and WebP, with no account or cloud sync. |
| Media Player / Films & TV | [**mpv**](https://mpv.io) | Small, keyboard-driven player with no GUI. |
| Streaming movies and shows | [**Stremio**](https://www.stremio.com) | One library for movies and shows from your sources, on desktop and TV. |
| Windows Calculator | [**FXCalc**](https://github.com/El3ubid/fxcalc) | Offline calculator and currency converter, 165 currencies bundled. My project; portable exe, not on winget yet. |
| Windows Search | [**Flow Launcher**](https://github.com/Flow-Launcher/Flow.Launcher) | Launcher for apps, commands and files. |
| Copilot app | [**Atomic Chat**](https://atomic.chat) | Chat with local AI models on your own PC, with no cloud account. |
| Browser downloads | [**AB Download Manager**](https://github.com/amir1376/ab-download-manager) | Resumable downloads with queues and speed limits. |
| Browser password autofill | [**Proton Pass**](https://proton.me/pass) | Passwords and passkeys in the browser extension and app, with 10 free hide-my-email aliases. Turn the browser's built-in autofill off so the two don't fight. |
| Nearby Share | [**LocalSend**](https://localsend.org) | Sends files between Windows, Android, iOS, Linux and macOS over the local network. |
| OneDrive | [**Nextcloud**](https://nextcloud.com) | Syncs files to your own Nextcloud server, or a hosted one. |
| Settings → Apps | [**Bulk Crap Uninstaller**](https://github.com/BCUninstaller/Bulk-Crap-Uninstaller) + [**UniGetUI**](https://github.com/Devolutions/UniGetUI) | Bulk silent uninstall. One window to update apps from winget, Scoop and Chocolatey. |
| Task Manager | [**Argus**](https://github.com/Ray-lea/Argus) | Processes, performance, services and startup apps in one window, resident in the system tray. |
| Clipchamp | [**LosslessCut**](https://losslesscut.com) | Trims video without re-encoding. |
| Game Bar recorder | [**OBS Studio**](https://obsproject.com) | Recording and streaming controls that Game Bar does not have. |
| Remote Desktop | [**Parsec**](https://parsec.app) — alt: [**Punktfunk**](https://punktfunk.unom.io/en/) | Remote access and game streaming from another PC or a phone. Punktfunk gives each connected screen its own virtual display, for couch or TV play. |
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
```

| Tool | Why |
|---|---|
| [**Git**](https://git-scm.com) | Version control. |
| [**GitHub CLI**](https://cli.github.com) | Issues, PRs and releases from the terminal. |
| [**Rustup**](https://rustup.rs) | Rust toolchain manager. |
| [**Bun**](https://bun.sh) | JavaScript runtime and package manager. |
| [**OpenCode**](https://opencode.ai) | AI coding agent that runs in the terminal. |

## Make them your defaults

Installing an app does not make it the Windows default. In **Settings → Apps → Default apps**, search for the app and assign what it should open — for example Brave for web links (it has a Set default button), ImageGlass for photos, mpv for videos, and Notepad++ for text files.

## Settings to change

Do these after installing the apps:

1. **Show file extensions** — in File Explorer: View → Show → File name extensions.
2. **Classic right-click menu** (Windows 11) — open Registry Editor, go to `HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}`, create a new key inside it named `InprocServer32` (leave it empty), then restart Explorer or sign out and back in.
3. **End Task on the taskbar** (Windows 11) — Settings → System → For developers → End task.
4. **Ads and suggestions off** — in Settings → Privacy & security and Settings → Personalization, turn off the advertising ID, tailored experiences, Start and lock-screen suggestions, and tips. (Use the search box at the top of Settings if a name is hard to find.)
5. **Widgets and search highlights off** — Widgets: Settings → Personalization → Taskbar. Search highlights: Settings → Privacy & security → Search permissions.
6. **Fast Startup off** — Control Panel → Power Options → "Choose what the power buttons do" → uncheck "Turn on fast startup". Prevents driver and dual-boot weirdness from hybrid shutdowns.

You can turn any of these back on in the same place.

## Notes

- This is my personal Windows 11 setup. Pick only the apps you want — you do not need all of them.
- Apps install with winget (commands above) and uninstall from Settings or Bulk Crap Uninstaller.
- FXCalc is my own app. Windhawk mods are made by other people, so read what a mod does before turning it on.

## Credits

- [winget](https://github.com/microsoft/winget-cli) — the Windows Package Manager every install command on this page uses.
- [Windhawk](https://windhawk.net/) by Ramen Software and its mod authors — the taskbar, Explorer and Start menu mods.
- [Wispy Docs](https://wispydocs.pages.dev/windows/) — the Windows install guide linked at the top.
- Every app links to its own site or repository and belongs to its respective authors.

## License

Released under the MIT License. See the `LICENSE` file.
