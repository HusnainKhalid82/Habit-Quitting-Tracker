import SwiftUI

struct SplashView: View {
    @Binding var isActive: Bool
    @State private var size = 0.6
    @State private var opacity = 0.0

    var body: some View {
        ZStack {
            // Premium dark animated gradient background
            LinearGradient(
                colors: [Color(red: 0.1, green: 0.1, blue: 0.2), Color(red: 0.05, green: 0.05, blue: 0.1)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 24) {
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [.teal, .blue, .purple],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 120, height: 120)
                        .shadow(color: .teal.opacity(0.5), radius: 20, x: 0, y: 10)
                        
                    Image(systemName: "flame.fill")
                        .font(.system(size: 60, weight: .bold))
                        .foregroundColor(.white)
                }

                Text("Habit Quitting Tracker")
                    .font(.system(size: 28, design: .rounded))
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .shadow(color: .black.opacity(0.3), radius: 5, x: 0, y: 2)
            }
            .scaleEffect(size)
            .opacity(opacity)
            .onAppear {
                withAnimation(.spring(response: 0.8, dampingFraction: 0.6, blendDuration: 0.5)) {
                    self.size = 1.0
                    self.opacity = 1.0
                }
                
                // Transition to main app after delay
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    withAnimation(.easeInOut(duration: 0.5)) {
                        self.isActive = true
                    }
                }
            }
        }
    }
}

#Preview {
    SplashView(isActive: .constant(false))
}
