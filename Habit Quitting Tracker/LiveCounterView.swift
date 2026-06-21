import SwiftUI

struct LiveCounterView: View {
    var startDate: Date

    var body: some View {
        TimelineView(.periodic(from: Date(), by: 1.0)) { context in
            let elapsed = context.date.timeIntervalSince(startDate)
            let days = Int(elapsed / 86400)
            let hours = Int((elapsed.truncatingRemainder(dividingBy: 86400)) / 3600)
            let minutes = Int((elapsed.truncatingRemainder(dividingBy: 3600)) / 60)
            let seconds = Int(elapsed.truncatingRemainder(dividingBy: 60))

            VStack(spacing: 12) {
                Text("CURRENT STREAK")
                    .font(.system(size: 12, weight: .bold, design: .rounded))
                    .kerning(1.2)
                    .foregroundStyle(.secondary)

                HStack(spacing: 16) {
                    TimeBlock(value: days, label: "DAYS")
                    TimeBlock(value: hours, label: "HOURS")
                    TimeBlock(value: minutes, label: "MINS")
                    TimeBlock(value: seconds, label: "SECS")
                }
            }
            .frame(maxWidth: .infinity)
            .padding(24)
            .background(
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(Color(UIColor.secondarySystemGroupedBackground))
                    .shadow(color: Color.black.opacity(0.1), radius: 15, x: 5, y: 5)
                    .shadow(color: Color.white.opacity(0.2), radius: 10, x: -5, y: -5)
            )
        }
    }
}

struct TimeBlock: View {
    var value: Int
    var label: String

    var body: some View {
        VStack(spacing: 4) { 
            Text(String(format: "%02d", value))
                .font(.system(size: 32, weight: .bold, design: .rounded))
                .foregroundStyle(LinearGradient(colors: [.teal, .blue], startPoint: .top, endPoint: .bottom))
            
            Text(label)
                .font(.system(size: 10, weight: .semibold, design: .rounded))
                .foregroundStyle(.secondary)
        }
        .frame(minWidth: 50)
        .padding(.vertical, 12)
        .background(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .fill(Color(UIColor.tertiarySystemGroupedBackground))
                .shadow(color: .black.opacity(0.05), radius: 5, x: 2, y: 2)
        )
    }
}

#Preview {
    LiveCounterView(startDate: Date().addingTimeInterval(-400000))
}
