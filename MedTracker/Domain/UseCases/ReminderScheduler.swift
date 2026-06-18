import Foundation

public protocol ReminderScheduler {
    func scheduleReminder(id: Int64) async throws
    func cancelReminder(id: Int64) async throws
    func rescheduleAllEnabled() async throws
}
