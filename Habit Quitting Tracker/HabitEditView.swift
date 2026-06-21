import SwiftUI
import SwiftData

struct HabitEditView: View {
    var habit: Habit
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @State private var name: String = ""
    @State private var iconName: String = ""
    @State private var costPerUnit: String = ""
    @State private var unitsPerDay: String = ""

    init(habit: Habit) {
        self.habit = habit
        _name = State(initialValue: habit.name)
        _iconName = State(initialValue: habit.iconName)
        if let c = habit.costPerUnit { _costPerUnit = State(initialValue: String(c)) }
        if let u = habit.unitsPerDay { _unitsPerDay = State(initialValue: String(u)) }
    }

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Basic")) {
                    TextField("Name", text: $name)
                    TextField("SF Symbol", text: $iconName)
                }

                Section(header: Text("Money tracking (optional)")) {
                    TextField("Cost per unit", text: $costPerUnit)
                        .keyboardType(.decimalPad)
                    TextField("Units per day", text: $unitsPerDay)
                        .keyboardType(.decimalPad)
                }
            }
            .navigationTitle("Edit Habit")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { save() }
                }
                ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } }
            }
        }
    }

    func save() {
        habit.name = name
        habit.iconName = iconName
        habit.costPerUnit = Double(costPerUnit)
        habit.unitsPerDay = Double(unitsPerDay)
        Task {
            try? await modelContext.save()
            dismiss()
        }
    }
}

#Preview {
    let h = Habit(name: "Sugar", iconName: "cube.fill")
    HabitEditView(habit: h)
}
