import Foundation

public enum Frequency: String, Codable, CaseIterable {
    case daily = "DAILY"
    case hourly = "HOURLY"
}

public struct Medication: Identifiable, Codable, Equatable {
    public let id: Int64
    public var name: String
    public var doseAmount: Double
    public var doseUnit: String
    public var frequency: Frequency
    public var hourlyInterval: Int
    public var dailyInterval: Int
    public var notes: String
    public var currentLevel: Double
    public var lowLevelThreshold: Double
    public var lastTakenEpochMs: Int64
    public var colorArgb: Int
    public var updatedAtEpochMs: Int64

    public init(
        id: Int64 = 0,
        name: String,
        doseAmount: Double,
        doseUnit: String,
        frequency: Frequency = .daily,
        hourlyInterval: Int = 0,
        dailyInterval: Int = 1,
        notes: String = "",
        currentLevel: Double,
        lowLevelThreshold: Double,
        lastTakenEpochMs: Int64 = 0,
        colorArgb: Int = 0xFF006D3A, // Default MedGreenPrimary
        updatedAtEpochMs: Int64 = Int64(Date().timeIntervalSince1970 * 1000)
    ) {
        self.id = id
        self.name = name
        self.doseAmount = doseAmount
        self.doseUnit = doseUnit
        self.frequency = frequency
        self.hourlyInterval = hourlyInterval
        self.dailyInterval = dailyInterval
        self.notes = notes
        self.currentLevel = currentLevel
        self.lowLevelThreshold = lowLevelThreshold
        self.lastTakenEpochMs = lastTakenEpochMs
        self.colorArgb = colorArgb
        self.updatedAtEpochMs = updatedAtEpochMs
    }
}
