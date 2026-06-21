
# Clean Streak — Project snapshot

Overview:

This workspace contains a SwiftUI iOS 17+ app skeleton implementing a local-only habit quitting tracker using SwiftData for persistence, Swift Charts for simple charts, and UserNotifications for local reminders/milestones.

Files added/updated by the assistant:

- [CleanStreakApp.swift](Habit Quitting Tracker/CleanStreakApp.swift) — App entry; creates a `ModelContainer` for `Habit` and `Relapse`.
- [Models.swift](Habit Quitting Tracker/Models.swift) — SwiftData `@Model` classes: `Habit` and `Relapse` with relationships.
- [ContentView.swift](Habit Quitting Tracker/ContentView.swift) — App root wired to `MainTabView`.
- [MainTabView.swift](Habit Quitting Tracker/MainTabView.swift) — `TabView` with Home, Stats, Milestones, Settings.
- [OnboardingFlowView.swift](Habit Quitting Tracker/OnboardingFlowView.swift), [OnboardingStep1View.swift](Habit Quitting Tracker/OnboardingStep1View.swift), [OnboardingStep2View.swift](Habit Quitting Tracker/OnboardingStep2View.swift), [OnboardingStep3View.swift](Habit Quitting Tracker/OnboardingStep3View.swift) — Stepped onboarding wizard (separate screen per step) with save into SwiftData.
- [OnboardingModel.swift](Habit Quitting Tracker/OnboardingModel.swift) — Temporary onboarding state.
- [HomeView.swift](Habit Quitting Tracker/HomeView.swift), [HabitSwitcherView.swift](Habit Quitting Tracker/HabitSwitcherView.swift), [LiveCounterView.swift](Habit Quitting Tracker/LiveCounterView.swift), [MoneySavedView.swift](Habit Quitting Tracker/MoneySavedView.swift), [RelapseSheetView.swift](Habit Quitting Tracker/RelapseSheetView.swift) — Home UI, live ticker, relapse logging.
- [StatsView.swift](Habit Quitting Tracker/StatsView.swift) — Stats tab: streak tiles, calendar-style heatmap, and `Charts` breakdown for relapse reasons.
- [MilestonesView.swift](Habit Quitting Tracker/MilestonesView.swift) — Badge grid for milestones; unlock logic.
- [NotificationManager.swift](Habit Quitting Tracker/NotificationManager.swift) — Requests notification permission, schedules milestone notifications, and daily reminders (stores settings in `UserDefaults`).
- [SettingsView.swift](Habit Quitting Tracker/SettingsView.swift), [HabitEditView.swift](Habit Quitting Tracker/HabitEditView.swift) — Settings, daily reminder toggle/time picker, milestone toggle, habit edit/delete/reset.
- [README_PROJECT_CONTENT.md](Habit Quitting Tracker/README_PROJECT_CONTENT.md) — this file.

Notes on behavior and design choices:

- Onboarding is a stepped wizard presented modally; each step is a separate view as requested.
- Live streak counter uses `TimelineView` to tick every second with a smooth monospaced display.
- Relapse logging creates a `Relapse` record and resets the habit's `startDate` to now; relapses remain in history.
- Heatmap is a SwiftUI grid approximating daily squares for the last ~120 days; relapse days are highlighted.
- Milestone notifications are scheduled when the app becomes active; notified milestone IDs are tracked in `UserDefaults` to avoid duplicates.
- No external dependencies; uses SwiftUI, SwiftData, Charts, and UserNotifications only.

Previews:

Most views include `#Preview` blocks so you can inspect them in the Xcode canvas.

How to run locally (Xcode):

1. Open the workspace in Xcode:

```bash
open "Habit Quitting Tracker.xcodeproj"
```

2. Select the `Habit Quitting Tracker` scheme and a simulator (or device) and run (⌘R).
3. On first run, the onboarding modal can be used to create a habit; grant notification permissions when prompted to test reminders/milestones.

Limitations & next steps you might want:

- The heatmap layout is a SwiftUI approximation; you can refine layout/labels for month boundaries.
- The flexible tag-wrapping helper in `RelapseSheetView` is a simple implementation and can be swapped for a more robust layout if needed.
- App icon and launch assets are not modified here — add a custom app icon in `Assets.xcassets` when ready.

If you'd like, I can:

- Polish UI copy and colors to match a calm/supportive tone across screens.
- Improve heatmap visuals and add month labels.
- Add unit tests or snapshots for critical views.

