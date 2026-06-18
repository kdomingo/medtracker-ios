import Foundation

public struct MedicationSuggestion: Codable, Equatable {
    public let name: String
    public let genericName: String?
    public let doseAmount: Double?
    public let doseUnit: String
    public let frequencyHint: Frequency?
    public let dailyIntervalHint: Int?
    public let hourlyIntervalHint: Int?
    public let usageNote: String?
    public let warning: String?

    public init(
        name: String,
        genericName: String? = nil,
        doseAmount: Double? = nil,
        doseUnit: String = "tablet",
        frequencyHint: Frequency? = nil,
        dailyIntervalHint: Int? = nil,
        hourlyIntervalHint: Int? = nil,
        usageNote: String? = nil,
        warning: String? = nil
    ) {
        self.name = name
        self.genericName = genericName
        self.doseAmount = doseAmount
        self.doseUnit = doseUnit
        self.frequencyHint = frequencyHint
        self.dailyIntervalHint = dailyIntervalHint
        self.hourlyIntervalHint = hourlyIntervalHint
        self.usageNote = usageNote
        self.warning = warning
    }
}
