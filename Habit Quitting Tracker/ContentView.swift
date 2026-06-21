import SwiftUI

struct ContentView: View {
    @State private var isSplashFinished = false

    var body: some View {
        ZStack {
            if isSplashFinished {
                MainTabView()
                    .transition(.opacity)
            } else {
                SplashView(isActive: $isSplashFinished)
            }
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    MainTabView()
}
