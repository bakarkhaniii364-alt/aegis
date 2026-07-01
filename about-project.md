# aegis - Automated Engine for Guidance, Integration, and Scheduling

Welcome to **aegis**, your automated developer workspace manager and assistant! This application is designed to be a fast, responsive, and aesthetically stunning central control hub for all your coding projects, software tools, active countdown timers, focus sessions, and finance ledgers.

Rebuilt into a native desktop experience with **Electron** and structured under the Windows 11 Fluent Design System, it features Mica surfaces, precise controls, dual-stroke lighting borders, and a custom status bar.

---

## 🛠️ Key Features

* **Fluent Settings GUI Dashboard**:
  * Organize your programming projects and bind each to its software of choice (Blender, Photoshop, VS Code, etc.).
  * Browse real-time folder files in the project subfolders in a built-in File Explorer view.
  * Zipping/Archiving: Instantly package projects into a `.zip` archive using Windows native PowerShell `Compress-Archive` with one click.
  * Safe Deletions: Click delete on any project to prompt a choice between "Remove from aegis Dashboard Only" or "Physically Delete All Files on Disk Recursively".
  * Customize and add new softwares with custom tags and automatically assigned accent colors.
* **Raycast-Style Centered Command Bar**:
  * Summon search overlay globally using the `Ctrl + Shift + Space` hotkey.
  * Captures and blurs your active screen background dynamically in under 30ms.
  * Search and filter project cards by name, description, or software tags, and launch them instantly.
* **Deep Focus Mode**:
  * Stop background distractions like browsers, Steam, Discord, or other unneeded applications automatically.
* **Real-time Active Countdown Ticker**:
  * Timers and alarms scheduled inside aegis tick down in real-time in both the Settings view and the Command Bar footer.

---

## 💻 Summon Commands (Slash Commands)

Type `/` inside the global Command Bar to unlock system shortcuts:

* `/settings` — Summons the Settings GUI panel.
* `/focus` — Toggles Deep Focus Mode (automatically terminates blocklisted executables).
* `/timer [minutes]` — Starts a focus session countdown timer (defaults to 25 minutes).
* `/reminder [message] [minutes]` — Schedules a custom popup reminder (defaults to 10 minutes).
* `/exit` — Fully quits the background aegis engine.

---

## 🚀 Getting Started

1. To launch the application, run the **[run_launcher.bat](file:///c:/Projects/AEGIS/run_launcher.bat)** file.
2. The launcher will verify npm dependencies and run the application using Electron.
3. Summons your search bar anytime with `Ctrl + Shift + Space`. Double-click the system tray icon to open settings.