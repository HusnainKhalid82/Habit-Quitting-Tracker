import SwiftUI
import SwiftData

struct MoneySavedView: View {
    var habit: Habit

    var body: some View {
        HStack(spacing: 16) {
            ZStack {
                Circle()
                    .fill(LinearGradient(colors: [.green, .mint], startPoint: .topLeading, endPoint: .bottomTrailing))
                    .frame(width: 50, height: 50)
                    .shadow(color: .green.opacity(0.4), radius: 8, x: 0, y: 4)
                Image(systemName: "banknote.fill")
                    .foregroundColor(.white)
                    .font(.title2)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text("MONEY SAVED")
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .kerning(1.0)
                    .foregroundStyle(.secondary)

                if let cost = habit.costPerUnit, let units = habit.unitsPerDay {
                    let days = max(0, Int(Date().timeIntervalSince(habit.startDate) / 86400))
                    let total = cost * units * Double(days)
                    Text(total, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))
                        .font(.system(size: 28, weight: .bold, design: .rounded))
                        .foregroundStyle(.primary)
                } else {
                    Text("No cost data")
                        .foregroundStyle(.secondary)
                        .font(.subheadline)
                }
            }
            Spacer()
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(Color(UIColor.secondarySystemGroupedBackground))
                .shadow(color: Color.black.opacity(0.1), radius: 15, x: 5, y: 5)
                .shadow(color: Color.white.opacity(0.2), radius: 10, x: -5, y: -5)
        )
    }
}

#Preview {
    let h = Habit(name: "Sugar", iconName: "cube.fill", startDate: Date().addingTimeInterval(-86400*10), costPerUnit: 0.5, unitsPerDay: 5)
    MoneySavedView(habit: h)
}
