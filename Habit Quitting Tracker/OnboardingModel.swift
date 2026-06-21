import Foundation
import SwiftUI
import Combine

class OnboardingModel: ObservableObject {
    @Published var name: String = ""
    @Published var iconName: String = "heart"
    @Published var isCustom: Bool = false
    @Published var customName: String = ""
    @Published var startDate: Date = Date()
    @Published var trackMoney: Bool = false
    @Published var costPerUnit: String = ""
    @Published var unitsPerDay: String = ""

    var resolvedName: String {
        isCustom && !customName.isEmpty ? customName : name
    }

    var costPerUnitValue: Double? { Double(costPerUnit) }
    var unitsPerDayValue: Double? { Double(unitsPerDay) }
}

#Preview {
    EmptyView()
}
