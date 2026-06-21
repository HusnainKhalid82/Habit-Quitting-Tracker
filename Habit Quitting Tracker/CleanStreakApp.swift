import SwiftUI
import SwiftData

@main
struct CleanStreakApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: Habit.self, Relapse.self)
        }
    }
}
