import Foundation
import UserNotifications
import SwiftData

final class NotificationManager {
    static let shared = NotificationManager()
    private init() {}

    func requestAuthorization() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if let error = error { print("Notification auth error: \(error)") }
            print("Notifications granted: \(granted)")
        }
    }

    func checkForMilestones(in context: ModelContext) {
        guard milestoneNotificationsEnabled() else { return }
        // Milestones in days
        let milestones = [1, 3, 7, 14, 30, 90, 180, 365]

        // Fetch all habits via FetchDescriptor
        let fetchDescriptor = FetchDescriptor<Habit>()
        let allHabits: [Habit]
        do {
            allHabits = try context.fetch(fetchDescriptor)
        } catch {
            print("Failed to fetch habits: \(error)")
            allHabits = []
        }

        for habit in allHabits {
            let days = Calendar.current.dateComponents([.day], from: habit.startDate, to: Date()).day ?? 0
            var notified = notifiedMilestones(for: habit)

            for m in milestones {
                if days >= m && !notified.contains(m) {
                    // schedule notification immediately
                    let title = "Milestone: \(habit.name)"
                    let body = "You've reached \(m) day\(m == 1 ? "" : "s") — congrats on your progress."
                    scheduleImmediateNotification(title: title, body: body)
                    notified.append(m)
                }
            }
            setNotifiedMilestones(notified, for: habit)
        }
    }

    private func scheduleImmediateNotification(title: String, body: String) {
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .default

        let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: nil)
        UNUserNotificationCenter.current().add(request) { error in
            if let error = error { print("Failed to schedule notification: \(error)") }
        }
    }

    // MARK: - Daily reminder helpers
    func scheduleDailyReminder(at date: Date) {
        // store time
        let comps = Calendar.current.dateComponents([.hour, .minute], from: date)
        var timeDict: [String: Int] = [:]
        timeDict["hour"] = comps.hour ?? 9
        timeDict["minute"] = comps.minute ?? 0
        UserDefaults.standard.set(timeDict, forKey: "dailyReminderTime")
        UserDefaults.standard.set(true, forKey: "dailyReminderEnabled")

        let content = UNMutableNotificationContent()
        content.title = "Daily check-in"
        content.body = "How are you doing today? Tap to log a quick update."
        content.sound = .default

        var dateComponents = DateComponents()
        dateComponents.hour = comps.hour
        dateComponents.minute = comps.minute

        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        let request = UNNotificationRequest(identifier: "dailyReminder", content: content, trigger: trigger)
        UNUserNotificationCenter.current().add(request) { error in if let error = error { print("Daily reminder schedule error: \(error)") } }
    }

    func cancelDailyReminder() {
        UserDefaults.standard.set(false, forKey: "dailyReminderEnabled")
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: ["dailyReminder"])
    }

    // MARK: - Milestone toggle helpers
    func setMilestoneNotificationsEnabled(_ enabled: Bool) {
        UserDefaults.standard.set(enabled, forKey: "milestoneNotificationsEnabled")
        if enabled {
            // check immediately
            // note: caller should call checkForMilestones(in:)
        }
    }

    func milestoneNotificationsEnabled() -> Bool {
        return UserDefaults.standard.object(forKey: "milestoneNotificationsEnabled") as? Bool ?? true
    }

    // Persist per-habit notified milestones using UserDefaults
    private func key(for habit: Habit) -> String { "notifiedMilestones_\(habit.id.uuidString)" }

    private func notifiedMilestones(for habit: Habit) -> [Int] {
        let k = key(for: habit)
        return UserDefaults.standard.array(forKey: k) as? [Int] ?? []
    }

    private func setNotifiedMilestones(_ values: [Int], for habit: Habit) {
        let k = key(for: habit)
        UserDefaults.standard.set(values, forKey: k)
    }
}
