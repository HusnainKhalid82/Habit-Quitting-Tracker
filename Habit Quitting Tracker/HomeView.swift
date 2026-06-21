import SwiftUI
import SwiftData

struct HomeView: View {
    @Query(sort: [SortDescriptor(\Habit.createdAt, order: .forward)]) var habits: [Habit]
    @State private var selectedHabitID: UUID?
    @State private var showingRelapseSheet = false
    @State private var showingOnboarding = false

    var selectedHabit: Habit? {
        guard let id = selectedHabitID else { return habits.first }
        return habits.first(where: { $0.id == id })
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                HabitSwitcherView(habits: habits, selectedHabitID: $selectedHabitID)

                if let habit = selectedHabit {
                    LiveCounterView(startDate: habit.startDate)
                        .padding()

                    MoneySavedView(habit: habit)
                        .padding(.horizontal)

                    Button(action: { showingRelapseSheet = true }) {
                        Text("I slipped")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.orange.opacity(0.2))
                            .foregroundColor(.primary)
                            .cornerRadius(10)
                    }
                    .sheet(isPresented: $showingRelapseSheet) {
                        if let habit = selectedHabit {
                            RelapseSheetView(habit: habit)
                        } else {
                            Text("No habit selected")
                        }
                    }
                } else {
                    VStack(spacing: 12) {
                        Text("No habits yet")
                            .font(.title3.weight(.semibold))
                        Button("Add your first habit") { showingOnboarding = true }
                            .buttonStyle(.borderedProminent)
                    }
                }

                Spacer()
            }
            .padding()
            .navigationTitle("Home")
            .sheet(isPresented: $showingOnboarding) { OnboardingFlowView() }
        }
    }
}

#Preview {
    let container = try? ModelContainer(for: Habit.self, Relapse.self)
    if let container {
        HomeView()
            .modelContainer(container)
    } else {
        Text("Preview setup failed")
    }
}
