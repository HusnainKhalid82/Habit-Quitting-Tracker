import SwiftUI
import SwiftData

struct MilestonesView: View {
    @Query(sort: [SortDescriptor(\Habit.createdAt, order: .forward)]) var habits: [Habit]
    @State private var selectedHabitID: UUID?

    let milestones = [1, 3, 7, 14, 30, 90, 180, 365]

    var selectedHabit: Habit? {
        guard let id = selectedHabitID else { return habits.first }
        return habits.first(where: { $0.id == id })
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                if habits.isEmpty {
                    VStack(spacing: 12) {
                        Text("No habits yet")
                            .font(.title3.weight(.semibold))
                        Text("Add a habit to start earning badges.")
                            .foregroundStyle(.secondary)
                    }
                } else {
                    Picker("Habit", selection: Binding(get: { selectedHabitID ?? habits.first!.id }, set: { selectedHabitID = $0 })) {
                        ForEach(habits, id: \.id) { habit in
                            Text(habit.name).tag(habit.id)
                        }
                    }
                    .pickerStyle(.menu)
                    .padding(.horizontal)

                    if let habit = selectedHabit {
                        LazyVGrid(columns: [GridItem(.adaptive(minimum: 120), spacing: 12)], spacing: 12) {
                            ForEach(milestones, id: \.self) { days in
                                let unlocked = isUnlocked(days: days, for: habit)
                                VStack(spacing: 8) {
                                    ZStack {
                                        RoundedRectangle(cornerRadius: 12)
                                            .fill(unlocked ? Color.accentColor.opacity(0.15) : Color(.systemGray6))
                                            .frame(height: 100)

                                        VStack {
                                            Image(systemName: unlocked ? "rosette.fill" : "lock.fill")
                                                .font(.title)
                                            Text(label(for: days))
                                                .font(.subheadline)
                                                .fontWeight(.semibold)
                                        }
                                    }
                                }
                            }
                        }
                        .padding()
                    }
                }

                Spacer()
            }
            .navigationTitle("Milestones")
        }
    }

    func isUnlocked(days: Int, for habit: Habit) -> Bool {
        let since = Calendar.current.dateComponents([.day], from: habit.startDate, to: Date()).day ?? 0
        return since >= days
    }

    func label(for days: Int) -> String {
        switch days {
        case 1: return "1 Day"
        case 3: return "3 Days"
        case 7: return "1 Week"
        case 14: return "2 Weeks"
        case 30: return "1 Month"
        case 90: return "3 Months"
        case 180: return "6 Months"
        case 365: return "1 Year"
        default: return "\(days) days"
        }
    }
}

#Preview {
    let container = try? ModelContainer(for: Habit.self, Relapse.self)
    if let container {
        MilestonesView()
            .modelContainer(container)
    } else {
        Text("Preview setup failed")
    }
}
