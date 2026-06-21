# Clean Streak (Habit Quitting Tracker)

> A calm, privacy-first iOS app to help people quit or reduce habits by tracking streaks, relapses, money saved, and milestones — fully on-device.

---

## Summary

Clean Streak helps users quit or reduce habits (smoking, sugar, alcohol, social media, junk food, gambling, etc.) using a supportive, data-focused approach. Users add habits through a stepped onboarding, view a live streak counter, log slips with optional reasons, inspect a calendar heatmap and charts of relapse reasons, and receive optional daily reminders and milestone notifications.

There is no backend: all data is stored locally with SwiftData. The app is built for iOS 17+ using SwiftUI, SwiftData, Swift Charts, and UserNotifications.

## Key features

- Stepped onboarding for adding habits (preset options + custom)
- Live streak counter that updates every second
- Optional cost tracking (cost per unit × units per day) to calculate money saved
- Calm, non‑judgmental relapse logging with optional reason tags; relapses are preserved and streaks reset
- Stats tab with calendar-style heatmap and Charts breakdown of relapse reasons
- Milestones (1 day, 3 days, 1 week, 2 weeks, 1 month, 3 months, 6 months, 1 year) with local notifications
- Settings: edit/delete habits, reset streak, toggle daily reminders and milestone notifications
- Full SwiftUI previews for major views to speed up UI iteration

## Data model (summary)

- `Habit` (SwiftData model)
  - `id: UUID`, `name: String`, `iconName: String`, `startDate: Date`, `costPerUnit: Double?`, `unitsPerDay: Double?`, `createdAt: Date`, `relapses: [Relapse]`
- `Relapse` (SwiftData model)
  - `id: UUID`, `date: Date`, `reasonTag: String?`, `habit: Habit?`

## Project structure (important files)

- `CleanStreakApp.swift` — App entry, sets up `ModelContainer`
- `Models.swift` — SwiftData `@Model` classes (`Habit`, `Relapse`)
- `OnboardingFlowView.swift` + `OnboardingStep1/2/3View.swift` — stepped onboarding
- `HomeView.swift`, `LiveCounterView.swift`, `HabitSwitcherView.swift`, `MoneySavedView.swift`, `RelapseSheetView.swift` — Home + relapse logging
- `StatsView.swift` — heatmap, streak tiles, charts
- `MilestonesView.swift`, `NotificationManager.swift` — milestones and notification helpers
- `SettingsView.swift`, `HabitEditView.swift` — settings and habit management

## Requirements

- Xcode 15 or later
- iOS 17 SDK (deployment target iOS 17+)

## Build & run (local)

1. Open the project in Xcode:

```bash
open "Habit Quitting Tracker.xcodeproj"
```

2. Select the `Habit Quitting Tracker` scheme and a simulator (or device).
3. Build (⌘B) then Run (⌘R).
4. On first launch grant notification permission when prompted to test reminders and milestones.

## Notes & limitations

- All data is stored on-device using SwiftData. No networking or external services are used.
- Heatmap is implemented with a SwiftUI grid approximation — you can refine month labels or layout if desired.
- The flexible tag-wrapping layout in relapse logging is simple but functional; it can be replaced with a more advanced wrapper if needed.

## Privacy

Clean Streak is privacy-focused: no analytics, no backend, and no external APIs. All data remains on the user's device.

## Contribution & contact

This is a personal project. If you'd like to contribute or report issues, open a GitHub issue or create a PR against the repository.

---

### Quick commit & push commands

Run these from your project root (`/Users/husnainkhalid/Desktop/All/Habit Quitting Tracker/Habit Quitting Tracker`).

If this is a new repository (no `.git` yet):

```bash
git init
git add .
git commit -m "Initial import: Clean Streak (Habit Quitting Tracker)"
git branch -M main
git remote add origin https://github.com/HusnainKhalid82/Habit-Quitting-Tracker.git
git push -u origin main
```

If the repo already exists and has `origin`:

```bash
git add .
git commit -m "Update: app scaffolding, onboarding, home, stats, milestones, settings"
git pull --rebase origin main   # resolve conflicts if prompted
git push origin main
```

If you prefer SSH to avoid PAT prompts, set remote first:

```bash
git remote set-url origin git@github.com:HusnainKhalid82/Habit-Quitting-Tracker.git
git push -u origin main
```

If you run into authentication errors, use a GitHub personal access token (PAT) as the password for HTTPS pushes, or configure SSH keys.

---

If you want, I can also prepare a concise `CHANGELOG.md` and a short release note for the initial commit — tell me which you'd prefer and I will add it now.