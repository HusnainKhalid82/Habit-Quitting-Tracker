import SwiftUI
import SwiftData

struct SettingsView: View {
    @Query(sort: [SortDescriptor(\Habit.createdAt, order: .forward)]) var habits: [Habit]
    @Environment(\.modelContext) private var modelContext

    @AppStorage("dailyReminderEnabled") private var dailyReminderEnabled: Bool = false
    @AppStorage("milestoneNotificationsEnabled") private var milestoneNotificationsEnabled: Bool = true
    @AppStorage("dailyReminderTime") private var dailyReminderTimeDict: [String: Int] = ["hour":20, "minute":0]

    @State private var showingEdit: Bool = false
    @State private var editingHabit: Habit? = nil
    @State private var deleteConfirmHabit: Habit? = nil
    @State private var resetConfirmHabit: Habit? = nil

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Notifications")) {
                    Toggle("Daily check-in reminder", isOn: $dailyReminderEnabled)
                        .onChange(of: dailyReminderEnabled) { new in
                            if new {
                                // show default time or previous
                                let hour = dailyReminderTimeDict["hour"] ?? 20
                                let minute = dailyReminderTimeDict["minute"] ?? 0
                                var comps = DateComponents(); comps.hour = hour; comps.minute = minute
                                let date = Calendar.current.date(from: comps) ?? Date()
                                NotificationManager.shared.scheduleDailyReminder(at: date)
                            } else {
                                NotificationManager.shared.cancelDailyReminder()
                            }
                        }

                    if dailyReminderEnabled {
                        DatePicker("Reminder time", selection: Binding(get: {
                            let hour = dailyReminderTimeDict["hour"] ?? 20
                            let minute = dailyReminderTimeDict["minute"] ?? 0
                            return Calendar.current.date(from: DateComponents(hour: hour, minute: minute)) ?? Date()
                        }, set: { new in
                            let comps = Calendar.current.dateComponents([.hour, .minute], from: new)
                            dailyReminderTimeDict["hour"] = comps.hour
                            dailyReminderTimeDict["minute"] = comps.minute
                            NotificationManager.shared.scheduleDailyReminder(at: new)
                        }), displayedComponents: .hourAndMinute)
                    }

                    Toggle("Milestone notifications", isOn: $milestoneNotificationsEnabled)
                        .onChange(of: milestoneNotificationsEnabled) { new in
                            NotificationManager.shared.setMilestoneNotificationsEnabled(new)
                            if new {
                                NotificationManager.shared.checkForMilestones(in: modelContext)
                            }
                        }
                }

                Section(header: Text("Habits")) {
                    if habits.isEmpty { Text("No habits yet") }
                    ForEach(habits, id: \.id) { habit in
                        HStack {
                            Image(systemName: habit.iconName)
                            VStack(alignment: .leading) {
                                Text(habit.name)
                                    .font(.body)
                                Text("Started \(habit.startDate, style: .date)")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                            Spacer()
                            Button("Edit") { editingHabit = habit; showingEdit = true }
                            Button(role: .destructive) { deleteConfirmHabit = habit } label: { Image(systemName: "trash") }
                            Button { resetConfirmHabit = habit } label: { Image(systemName: "arrow.counterclockwise") }
                        }
                    }
                }
            }
            .navigationTitle("Settings")
            .sheet(isPresented: $showingEdit) {
                if let habit = editingHabit {
                    HabitEditView(habit: habit)
                }
            }
            .confirmationDialog("Delete habit? This cannot be undone.", isPresented: Binding(get: { deleteConfirmHabit != nil }, set: { if !$0 { deleteConfirmHabit = nil } })) {
                Button("Delete", role: .destructive) {
                    if let h = deleteConfirmHabit {
                        modelContext.delete(h)
                        Task { try? await modelContext.save() }
                    }
                    deleteConfirmHabit = nil
                }
                Button("Cancel", role: .cancel) { deleteConfirmHabit = nil }
            }
            .confirmationDialog("Reset streak for this habit?", isPresented: Binding(get: { resetConfirmHabit != nil }, set: { if !$0 { resetConfirmHabit = nil } })) {
                Button("Reset", role: .destructive) {
                    if let h = resetConfirmHabit {
                        h.startDate = Date()
                        Task { try? await modelContext.save() }
                    }
                    resetConfirmHabit = nil
                }
                Button("Cancel", role: .cancel) { resetConfirmHabit = nil }
            }
        }
    }
}

#Preview {
    let container = try? ModelContainer(for: Habit.self, Relapse.self)
    if let container {
        SettingsView()
            .modelContainer(container)
    } else {
        Text("Preview setup failed")
    }
}
