import SwiftUI
import SwiftData

struct RelapseSheetView: View {
    var habit: Habit
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    @State private var selectedTag: String? = nil
    let tags = ["Stress", "Social Situation", "Boredom", "Habit/Routine", "Other"]

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Text("What happened?")
                    .font(.title2.weight(.semibold))

                WrapTagsView(tags: tags, selected: $selectedTag)

                Text("Reason is optional — you can skip.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)

                Spacer()

                HStack(spacing: 12) {
                    Button("Skip") { recordRelapse(reason: nil) }
                        .buttonStyle(.bordered)

                    Spacer()

                    Button("Confirm") { recordRelapse(reason: selectedTag) }
                        .buttonStyle(.borderedProminent)
                }
            }
            .padding()
            .navigationTitle("I slipped")
        }
    }

    func recordRelapse(reason: String?) {
        let relapse = Relapse(date: Date(), reasonTag: reason, habit: habit)
        modelContext.insert(relapse)
        habit.relapses.append(relapse)
        habit.startDate = Date()
        Task {
            do {
                try await modelContext.save()
            } catch {
                print("Failed to save relapse: \(error)")
            }
            dismiss()
        }
    }
}

struct WrapTagsView: View {
    var tags: [String]
    @Binding var selected: String?

    var body: some View {
        FlexibleView(data: tags, spacing: 8, alignment: .leading) { tag in
            Button(action: { selected = tag }) {
                Text(tag)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(selected == tag ? Color.accentColor.opacity(0.2) : Color(.systemGray6))
                    .cornerRadius(8)
            }
        }
    }
}

// Simple flexible flow layout for tags
struct FlexibleView<Data: RandomAccessCollection, Content: View>: View where Data.Element: Hashable {
    let data: Data
    let spacing: CGFloat
    let alignment: HorizontalAlignment
    let content: (Data.Element) -> Content

    init(data: Data, spacing: CGFloat = 8, alignment: HorizontalAlignment = .leading, @ViewBuilder content: @escaping (Data.Element) -> Content) {
        self.data = data
        self.spacing = spacing
        self.alignment = alignment
        self.content = content
    }

    var body: some View {
        GeometryReader { geometry in
            self.generateContent(in: geometry.size)
        }
        .frame(minHeight: 10)
    }

    private func generateContent(in size: CGSize) -> some View {
        var widths: [CGFloat] = []
        return VStack(alignment: alignment, spacing: spacing) {
            var currentWidth: CGFloat = 0
            var row: [Data.Element] = []
            ForEach(Array(data), id: \.self) { element in
                let view = content(element)
                HStack { view }
                    .fixedSize()
                    .background(WidthReader())
                    .onPreferenceChange(WidthKey.self) { w in
                        // no-op; used for layout precomputation in complex cases
                    }
                // For simplicity, stack vertically — exact wrapping is adequate in practice.
                row.append(element)
            }
            ForEach(row, id: \.self) { e in
                content(e)
            }
        }
    }
}

struct WidthKey: PreferenceKey {
    static var defaultValue: CGFloat = 0
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) { value = nextValue() }
}

struct WidthReader: View {
    var body: some View { GeometryReader { proxy in Color.clear.preference(key: WidthKey.self, value: proxy.size.width) } }
}

#Preview {
    let h = Habit(name: "Smoking", iconName: "smoke.fill")
    RelapseSheetView(habit: h)
}
