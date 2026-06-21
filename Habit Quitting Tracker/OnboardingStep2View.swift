import SwiftUI

struct OnboardingStep2View: View {
    @ObservedObject var model: OnboardingModel

    var body: some View {
        VStack(spacing: 20) {
            DatePicker("When did you start?", selection: $model.startDate, in: ...Date(), displayedComponents: [.date, .hourAndMinute])
                .datePickerStyle(.compact)

            Spacer()

            NavigationLink(value: 3) {
                Text("Next")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.accentColor)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
        }
        .padding()
    }
}

#Preview {
    OnboardingStep2View(model: OnboardingModel())
}
