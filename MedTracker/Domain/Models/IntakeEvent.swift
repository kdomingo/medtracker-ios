import Foundation

public struct IntakeEvent: Identifiable, Codable, Equatable {
    public let id: Int64
    public let medId: Int64
    public let amount: Double
    public let takenAtEpochMs: Int64

    public init(id: Int64 = 0, medId: Int64, amount: Double, takenAtEpochMs: Int64 = Int64(Date().timeIntervalSince1970 * 1000)) {
        self.id = id
        self.medId = medId
        self.amount = amount
        self.takenAtEpochMs = takenAtEpochMs
    }
}
