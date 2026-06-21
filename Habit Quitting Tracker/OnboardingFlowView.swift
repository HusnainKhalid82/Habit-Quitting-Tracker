import SwiftUI
import SwiftData

struct OnboardingFlowView: View {
    @Environment(\.dismiss) private var dismiss
    @StateObject private var model = OnboardingModel()

    var body: some View {
        NavigationStack {
            OnboardingStep1View(model: model)
                .navigationTitle("What are you quitting?")
                .toolbar { ToolbarItem(placement: .cancellationAction) { Button("Cancel") { dismiss() } } }
                .navigationDestination(for: Int.self) { step in
                    if step == 2 {
                        OnboardingStep2View(model: model)
                            .navigationTitle("Start Date")
                    } else if step == 3 {
                        OnboardingStep3View(model: model)
                            .navigationTitle("Money Tracking")
                    } else {
                        EmptyView()
                    }
                }
        }
        .onChange(of: model.isFinished) { _, finished in
            if finished {
                dismiss()
            }
        }
    }
}

#Preview {
    OnboardingFlowView()
}
