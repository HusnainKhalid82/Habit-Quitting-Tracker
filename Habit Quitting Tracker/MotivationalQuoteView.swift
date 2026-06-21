import SwiftUI

struct MotivationalQuoteView: View {
    @State private var currentQuote: String = ""
    @State private var currentAuthor: String = ""

    let quotes: [(String, String)] = [
        ("The secret of getting ahead is getting started.", "Mark Twain"),
        ("It does not matter how slowly you go as long as you do not stop.", "Confucius"),
        ("We are what we repeatedly do. Excellence, then, is not an act, but a habit.", "Aristotle"),
        ("Motivation is what gets you started. Habit is what keeps you going.", "Jim Ryun"),
        ("You will never change your life until you change something you do daily.", "John C. Maxwell"),
        ("Discipline is choosing between what you want now and what you want most.", "Abraham Lincoln"),
        ("First we make our habits, then our habits make us.", "Charles C. Noble"),
        ("The journey of a thousand miles begins with one step.", "Lao Tzu"),
        ("Small disciplines repeated with consistency every day lead to great achievements.", "John Maxwell"),
        ("Don't let a slip become a fall.", "Unknown")
    ]

    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: "quote.opening")
                .font(.title2)
                .foregroundStyle(
                    LinearGradient(colors: [.teal, .blue], startPoint: .topLeading, endPoint: .bottomTrailing)
                )
                .frame(maxWidth: .infinity, alignment: .leading)
            
            Text(currentQuote)
                .font(.system(size: 16, weight: .medium, design: .serif))
                .italic()
                .foregroundColor(.primary)
                .multilineTextAlignment(.leading)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            Text("— \(currentAuthor)")
                .font(.caption)
                .fontWeight(.bold)
                .foregroundColor(.secondary)
                .frame(maxWidth: .infinity, alignment: .trailing)
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(Color(UIColor.secondarySystemGroupedBackground))
                .shadow(color: Color.black.opacity(0.1), radius: 10, x: 5, y: 5)
                .shadow(color: Color.white.opacity(0.1), radius: 5, x: -2, y: -2)
        )
        .onAppear {
            setRandomQuote()
        }
    }
    
    private func setRandomQuote() {
        let random = quotes.randomElement()!
        currentQuote = random.0
        currentAuthor = random.1
    }
}

#Preview {
    MotivationalQuoteView()
        .padding()
}
