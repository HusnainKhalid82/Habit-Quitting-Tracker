import SwiftUI
import SwiftData

struct OnboardingStep3View: View {
    @ObservedObject var model: OnboardingModel
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 16) {
            Toggle("Track money saved?", isOn: $model.trackMoney)

            if model.trackMoney {
                TextField("Cost per unit (e.g. $0.50)", text: $model.costPerUnit)
                    .keyboardType(.decimalPad)
                    .textFieldStyle(.roundedBorder)
                TextField("Units per day (e.g. 10)", text: $model.unitsPerDay)
                    .keyboardType(.decimalPad)
                    .textFieldStyle(.roundedBorder)
            } else {
                Text("We'll focus on time reclaimed and streaks instead of money.")
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding()
            }

            HStack(spacing: 12) {
                Button("Skip") {
                    saveHabit()
                }
                .buttonStyle(.bordered)

                Spacer()

                Button("Finish") {
                    saveHabit()
                }
                .buttonStyle(.borderedProminent)
            }
            .padding(.top)

            Spacer()
        }
        .padding()
    }

    func saveHabit() {
        let name = model.resolvedName.isEmpty ? "Habit" : model.resolvedName
        let habit = Habit(name: name, iconName: model.iconName, startDate: model.startDate, costPerUnit: model.costPerUnitValue, unitsPerDay: model.unitsPerDayValue, createdAt: Date())
        modelContext.insert(habit)
        do {
            try modelContext.save()
        } catch {
            // silent for now; in production show an alert
            print("Failed to save habit: \(error)")
        }
        model.isFinished = true
    }
}

#Preview {
    OnboardingStep3View(model: OnboardingModel())
}
