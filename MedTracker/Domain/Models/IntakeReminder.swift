import Foundation

/// Reminder is stored as minutes since midnight (0..1439) with a days-of-week bitmask.
/// Bit positions: 0=Mon ... 6=Sun.
public struct IntakeReminder: Identifiable, Codable, Equatable {
    public let id: Int64
    public let medId: Int64
    public var minutesOfDay: Int
    public var daysOfWeekMask: Int
    public var enabled: Bool

    public init(id: Int64 = 0, medId: Int64, minutesOfDay: Int, daysOfWeekMask: Int, enabled: Bool) {
        self.id = id
        self.medId = medId
        self.minutesOfDay = minutesOfDay
        self.daysOfWeekMask = daysOfWeekMask
        self.enabled = enabled
    }
}
