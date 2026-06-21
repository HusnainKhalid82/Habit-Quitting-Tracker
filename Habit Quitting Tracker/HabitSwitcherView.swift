import SwiftUI
import SwiftData

struct HabitSwitcherView: View {
    var habits: [Habit]
    @Binding var selectedHabitID: UUID?

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 16) {
                ForEach(habits) { habit in
                    Button(action: { 
                        withAnimation(.spring()) { selectedHabitID = habit.id }
                    }) {
                        VStack(spacing: 8) {
                            ZStack {
                                Circle()
                                    .fill(selectedHabitID == habit.id ? 
                                          AnyShapeStyle(LinearGradient(colors: [.teal, .purple], startPoint: .topLeading, endPoint: .bottomTrailing)) : 
                                          AnyShapeStyle(Color(UIColor.tertiarySystemGroupedBackground)))
                                    .frame(width: 56, height: 56)
                                    .shadow(color: selectedHabitID == habit.id ? .teal.opacity(0.4) : .black.opacity(0.05), radius: 8, x: 0, y: 4)
                                
                                Image(systemName: habit.iconName)
                                    .font(.title2)
                                    .foregroundColor(selectedHabitID == habit.id ? .white : .primary)
                            }
                            
                            Text(habit.name)
                                .font(.system(size: 12, weight: .semibold, design: .rounded))
                                .foregroundColor(selectedHabitID == habit.id ? .primary : .secondary)
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 8)
        }
    }
}

#Preview {
    HabitSwitcherView(habits: [], selectedHabitID: .constant(nil))
}
