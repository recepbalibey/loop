<p align="center">
  <img src="Resources/AppIcon.png" width="110" alt="Loop icon">
</p>

<h1 align="center">Loop</h1>

<p align="center">
  <b>Reminders and a daily work log, in your Mac's menu bar.</b><br>
  No account. No network. No tracking.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/macOS-14%2B-blue" alt="macOS 14 or later">
  <img src="https://img.shields.io/badge/Swift-5.10%2B-orange" alt="Swift 5.10 or later">
  <img src="https://img.shields.io/badge/dependencies-none-brightgreen" alt="No dependencies">
</p>

<p align="center">
  <img src="docs/screenshots/main-panel.png" width="440" alt="Main panel with today's reminders">
</p>

<p align="center">
  <img src="docs/screenshots/edit-reminder.png" height="400" alt="Edit reminder window">
  &nbsp;&nbsp;
  <img src="docs/screenshots/preferences.png" height="400" alt="Preferences window">
</p>

## Features

| | |
|---|---|
| ⌨️ **Just type** | `Call Sam tomorrow at 3pm` becomes a scheduled reminder |
| ⏱️ **Time blocks** | Progress ring in the menu bar, with optional "Still on it?" check-ins |
| 🔁 **Repeat** | Daily, weekdays, or weekly |
| 🔔 **Act from alerts** | Mark Done or Snooze, with a sound for each alert type |
| 🏷️ **Organize** | Priorities, tags, search, and templates |
| 📝 **Work log** | Optional prompts through the day, saved as Markdown |
| 📤 **Export** | Markdown or calendar (`.ics`) |

Open Loop from anywhere with <kbd>⌥</kbd> <kbd>⌘</kbd> <kbd>L</kbd>.

## Install

Needs the Xcode Command Line Tools (`xcode-select --install`).

```bash
git clone https://github.com/recepbalibey/loop.git
cd loop
./build_app.sh
open Loop.app
```

## Privacy

Everything stays on your Mac, as plain files in `~/Library/Application Support/Loop/`.

## Development

```bash
./run_tests.sh
```
