import Foundation
import Combine

public protocol MedRepository {
    func observeMeds() -> AnyPublisher<[Medication], Never>
    func observeMed(id: Int64) -> AnyPublisher<Medication?, Never>
    func observeRemindersForMed(id: Int64) -> AnyPublisher<[IntakeReminder], Never>
    func observeRecentIntakes(id: Int64) -> AnyPublisher<[IntakeEvent], Never>
    
    func takeDose(medId: Int64, amount: Double, timestampMs: Int64) async throws
    func setLevel(medId: Int64, level: Double, timestampMs: Int64) async throws
    func deleteMedication(id: Int64) async throws
    
    func deleteReminder(id: Int64) async throws
    func upsertReminder(id: Int64, medId: Int64, minutesOfDay: Int, daysOfWeekMask: Int, enabled: Bool) async throws -> Int64
    
    func saveMedication(
        id: Int64,
        name: String,
        doseAmount: Double,
        doseUnit: String,
        frequency: Frequency,
        hourlyInterval: Int,
        dailyInterval: Int,
        notes: String,
        currentLevel: Double,
        lowLevelThreshold: Double,
        colorArgb: Int,
        nowEpochMs: Int64
    ) async throws -> Int64
}
