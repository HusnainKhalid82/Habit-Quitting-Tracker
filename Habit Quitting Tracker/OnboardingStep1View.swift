import SwiftUI

struct OnboardingStep1View: View {
    @ObservedObject var model: OnboardingModel

    struct Preset: Hashable {
        let name: String
        let icon: String
    }

    let presets: [Preset] = [
        Preset(name: "Smoking", icon: "smoke.fill"),
        Preset(name: "Vaping", icon: "leaf.fill"),
        Preset(name: "Alcohol", icon: "wineglass.fill"),
        Preset(name: "Sugar", icon: "cube.fill"),
        Preset(name: "Junk Food", icon: "takeoutbag.and.cup.and.straw.fill"),
        Preset(name: "Social Media", icon: "person.2.fill"),
        Preset(name: "Gambling", icon: "die.face.5.fill"),
        Preset(name: "Other", icon: "ellipsis")
    ]

    var body: some View {
        VStack(spacing: 16) {
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 12) {
                ForEach(presets, id: \.name) { preset in
                    Button(action: {
                        if preset.name == "Other" {
                            model.isCustom = true
                            model.name = ""
                        } else {
                            model.isCustom = false
                            model.name = preset.name
                            model.iconName = preset.icon
                        }
                    }) {
                        HStack {
                            Image(systemName: preset.icon)
                                .font(.title2)
                                .frame(width: 36, height: 36)
                            Text(preset.name)
                                .font(.body)
                                .foregroundStyle(.primary)
                        }
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background((model.isCustom && preset.name == "Other") || model.name == preset.name ? Color.accentColor.opacity(0.15) : Color(.systemGray6))
                        .cornerRadius(10)
                    }
                }
            }
            if model.isCustom {
                TextField("Enter habit name", text: $model.customName)
                    .textFieldStyle(.roundedBorder)
                    .padding(.horizontal)
            }

            NavigationLink(value: 2) {
                Text("Next")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background((model.isCustom ? !model.customName.isEmpty : !model.name.isEmpty) ? Color.accentColor : Color.gray.opacity(0.4))
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .padding(.top)

            Spacer()
        }
        .padding()
        .navigationDestination(for: Int.self) { value in
            if value == 2 {
                OnboardingStep2View(model: model)
            } else {
                EmptyView()
            }
        }
    }
}

#Preview {
    OnboardingStep1View(model: OnboardingModel())
}
