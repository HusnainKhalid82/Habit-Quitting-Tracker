import SwiftUI
import SwiftData
import Charts

struct StatsView: View {
    @Query(sort: [SortDescriptor(\Habit.createdAt, order: .forward)]) var habits: [Habit]
    @State private var selectedHabitID: UUID?

    var selectedHabit: Habit? {
        guard let id = selectedHabitID else { return habits.first }
        return habits.first(where: { $0.id == id })
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                if !habits.isEmpty {
                    Picker("Habit", selection: Binding(get: { selectedHabitID ?? habits.first!.id }, set: { selectedHabitID = $0 })) {
                        ForEach(habits, id: \.id) { habit in
                            Text(habit.name).tag(habit.id)
                        }
                    }
                    .pickerStyle(.menu)
                    .padding(.horizontal)

                    if let habit = selectedHabit {
                        HStack(spacing: 12) {
                            StreakTile(title: "Current Streak", days: currentStreak(for: habit))
                            StreakTile(title: "Longest Streak", days: longestStreak(for: habit))
                        }
                        .padding(.horizontal)

                        HeatmapView(habit: habit)
                            .frame(height: 220)
                            .padding(.horizontal)

                        if habit.relapses.count > 0 {
                            ReasonBreakdownChart(relapses: habit.relapses)
                                .padding()
                        }
                    }
                } else {
                    VStack(spacing: 12) {
                        Text("No habits yet")
                            .font(.title3.weight(.semibold))
                        Text("Add a habit to see stats and relapse history.")
                            .foregroundStyle(.secondary)
                    }
                }

                Spacer()
            }
            .navigationTitle("Stats")
        }
    }

    // Compute current streak in days since habit.startDate
    func currentStreak(for habit: Habit) -> Int {
        let now = Date()
        let days = Calendar.current.dateComponents([.day], from: habit.startDate, to: now).day ?? 0
        return max(0, days)
    }

    // Compute longest streak: naive approach based on relapse dates
    func longestStreak(for habit: Habit) -> Int {
        let relapses = habit.relapses.sorted(by: { $0.date < $1.date })
        var longest = 0
        var lastStart = habit.createdAt

        for r in relapses {
            let days = Calendar.current.dateComponents([.day], from: lastStart, to: r.date).day ?? 0
            longest = max(longest, days)
            lastStart = r.date
        }
        // tail segment
        let tail = Calendar.current.dateComponents([.day], from: lastStart, to: Date()).day ?? 0
        longest = max(longest, tail)
        return max(0, longest)
    }
}

struct StreakTile: View {
    var title: String
    var days: Int

    var body: some View {
        VStack(alignment: .leading) {
            Text(title).font(.caption.weight(.semibold)).foregroundStyle(.secondary)
            Text("\(days)")
                .font(.title2.weight(.semibold))
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(.regularMaterial)
        .cornerRadius(10)
    }
}

struct HeatmapView: View {
    var habit: Habit

    var body: some View {
        let days = 120
        let end = Calendar.current.startOfDay(for: Date())
        let start = Calendar.current.date(byAdding: .day, value: -days+1, to: end) ?? Date()

        let relapseSet = Set(habit.relapses.map { Calendar.current.startOfDay(for: $0.date) })

        GeometryReader { geo in
            let cols = 14
            let cellSize = geo.size.width / CGFloat(cols) - 4
            ScrollView(.vertical) {
                LazyVGrid(columns: Array(repeating: GridItem(.fixed(cellSize), spacing: 4), count: cols), spacing: 4) {
                    ForEach(0..<days, id: \.self) { offset in
                        let date = Calendar.current.date(byAdding: .day, value: -(days-1 - offset), to: end) ?? Date()
                        let dayStart = Calendar.current.startOfDay(for: date)

                        ZStack {
                            RoundedRectangle(cornerRadius: 4)
                                .fill(relapseSet.contains(dayStart) ? Color.yellow.opacity(0.9) : (date >= habit.startDate ? Color.green.opacity(0.5) : Color(.systemGray5)))
                            if relapseSet.contains(dayStart) {
                                Circle().fill(Color.red).frame(width: 6, height: 6)
                            }
                        }
                        .frame(width: cellSize, height: cellSize)
                        .help(Text(date, style: .date))
                    }
                }
                .padding(4)
            }
        }
        .background(.clear)
        .cornerRadius(8)
    }
}

struct ReasonBreakdownChart: View {
    var relapses: [Relapse]

    struct ReasonItem: Identifiable {
        var id: String { key }
        let key: String
        let count: Int
    }

    var body: some View {
        let grouped = Dictionary(grouping: relapses) { ($0.reasonTag ?? "Unspecified") }
        let data = grouped.map { ReasonItem(key: $0.key, count: $0.value.count) }

        Chart(data) { item in
            BarMark(x: .value("Reason", item.key), y: .value("Count", item.count))
        }
        .chartYAxis(.hidden)
        .frame(height: 160)
    }
}

#Preview {
    let container = try? ModelContainer(for: Habit.self, Relapse.self)
    if let container {
        StatsView()
            .modelContainer(container)
    } else {
        Text("Preview setup failed")
    }
}
