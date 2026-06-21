import SwiftUI
import SwiftData

struct MainTabView: View {
    @Environment(\.scenePhase) private var scenePhase
    @Environment(\.modelContext) private var modelContext

    var body: some View {
        TabView {
            HomeView()
                .tabItem { Label("Home", systemImage: "house") }

            StatsView()
                .tabItem { Label("Stats", systemImage: "chart.bar") }

            MilestonesView()
                .tabItem { Label("Milestones", systemImage: "rosette") }

            SettingsView()
                .tabItem { Label("Settings", systemImage: "gear") }
        }
        .onAppear {
            NotificationManager.shared.requestAuthorization()
            NotificationManager.shared.checkForMilestones(in: modelContext)
        }
        .onChange(of: scenePhase) { newPhase in
            if newPhase == .active {
                NotificationManager.shared.checkForMilestones(in: modelContext)
            }
        }
    }
}

    #Preview {
    let container = try? ModelContainer(for: Habit.self, Relapse.self)
    if let container {
        MainTabView()
            .modelContainer(container)
    } else {
        Text("Preview setup failed")
    }
}
