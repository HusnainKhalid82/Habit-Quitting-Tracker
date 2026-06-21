import Foundation
import SwiftData

@Model
class Habit {
    var id: UUID = UUID()
    var name: String
    var iconName: String
    var startDate: Date
    var costPerUnit: Double?
    var unitsPerDay: Double?
    var createdAt: Date
    @Relationship(deleteRule: .cascade) var relapses: [Relapse] = []

    init(name: String,
         iconName: String,
         startDate: Date = Date(),
         costPerUnit: Double? = nil,
         unitsPerDay: Double? = nil,
         createdAt: Date = Date()) {
        self.name = name
        self.iconName = iconName
        self.startDate = startDate
        self.costPerUnit = costPerUnit
        self.unitsPerDay = unitsPerDay
        self.createdAt = createdAt
    }
}

@Model
class Relapse {
    var id: UUID = UUID()
    var date: Date
    var reasonTag: String?
    @Relationship(inverse: \Habit.relapses) var habit: Habit?

    init(date: Date = Date(), reasonTag: String? = nil, habit: Habit? = nil) {
        self.date = date
        self.reasonTag = reasonTag
        self.habit = habit
    }
}
