import SwiftUI

struct InstructionsView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                
                VStack(spacing: 8) {
                    Image(systemName: "flame.fill")
                        .font(.system(size: 60))
                        .foregroundStyle(LinearGradient(colors: [.teal, .purple], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .padding(.bottom, 8)
                    Text("Welcome to Clean Streak")
                        .font(.title2.weight(.bold))
                    Text("Your personal habit quitting companion.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical)
                
                InstructionSection(
                    icon: "plus.circle.fill",
                    color: .teal,
                    title: "Getting Started",
                    content: "Tap the + button on the Home screen to add a habit you want to quit. You can set the start date, track how much money you used to spend on it, and set your own goals."
                )
                
                InstructionSection(
                    icon: "timer",
                    color: .blue,
                    title: "The Dashboard",
                    content: "Your dashboard shows a live 3D timer of your current streak. If you added cost data, it also calculates the exact amount of money you've saved by staying clean!"
                )
                
                InstructionSection(
                    icon: "exclamationmark.triangle.fill",
                    color: .orange,
                    title: "Handling Relapses",
                    content: "If you slip up, tap 'I Slipped'. The app will ask you why you relapsed (e.g., Stress, Boredom, Social). This resets your timer but saves your reason so you can learn your triggers."
                )
                
                InstructionSection(
                    icon: "chart.pie.fill",
                    color: .purple,
                    title: "Stats & Insights",
                    content: "Head over to the Stats tab to see your Longest Streak, your Current Level rank, and a Heatmap of your progress. You'll also see an interactive breakdown of your relapse triggers."
                )
                
                InstructionSection(
                    icon: "medal.fill",
                    color: .yellow,
                    title: "Milestones",
                    content: "Check the Milestones tab to earn badges as you cross significant time thresholds (1 week, 1 month, 1 year). Collect them all to become a Legend!"
                )
            }
            .padding()
        }
        .navigationTitle("Instructions")
        .navigationBarTitleDisplayMode(.inline)
        .background(Color(UIColor.systemGroupedBackground))
    }
}

struct InstructionSection: View {
    var icon: String
    var color: Color
    var title: String
    var content: String
    
    var body: some View {
        HStack(alignment: .top, spacing: 16) {
            Image(systemName: icon)
                .font(.title)
                .foregroundColor(color)
                .frame(width: 40)
            
            VStack(alignment: .leading, spacing: 6) {
                Text(title)
                    .font(.headline.weight(.bold))
                Text(content)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineSpacing(4)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(Color(UIColor.secondarySystemGroupedBackground))
                .shadow(color: Color.black.opacity(0.1), radius: 5, x: 2, y: 2)
        )
    }
}

#Preview {
    NavigationStack {
        InstructionsView()
    }
}
