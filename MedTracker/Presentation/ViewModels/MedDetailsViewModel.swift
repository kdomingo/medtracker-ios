import Foundation
import Combine

@MainActor
public class MedDetailsViewModel: ObservableObject {
    @Published public var med: Medication? = nil
    @Published public var reminders: [IntakeReminder] = []
    @Published public var recentIntakes: [IntakeEvent] = []
    @Published public var isLoading: Bool = false
    
    private let medId: Int64
    private let repo: MedRepository
    private let scheduler: ReminderScheduler
    private var cancellables = Set<AnyCancellable>()
    
    public init(medId: Int64, repo: MedRepository, scheduler: ReminderScheduler) {
        self.medId = medId
        self.repo = repo
        self.scheduler = scheduler
        self.isLoading = true
        
        Publishers.CombineLatest3(
            repo.observeMed(id: medId),
            repo.observeRemindersForMed(id: medId),
            repo.observeRecentIntakes(id: medId)
        )
        .receive(on: RunLoop.main)
        .sink { [weak self] med, reminders, recent in
            self?.med = med
            self?.reminders = reminders
            self?.recentIntakes = recent
            self?.isLoading = false
        }
        .store(in: &cancellables)
    }
    
    public func takeDose(amount: Double, timestampMs: Int64 = Int64(Date().timeIntervalSince1970 * 1000)) {
        Task {
            do {
                try await repo.takeDose(medId: medId, amount: amount, timestampMs: timestampMs)
            } catch {
                print("Error taking dose: \(error)")
            }
        }
    }
    
    public func restock(amount: Double) {
        Task {
            guard let current = med?.currentLevel else { return }
            do {
                try await repo.setLevel(medId: medId, level: current + amount, timestampMs: Int64(Date().timeIntervalSince1970 * 1000))
            } catch {
                print("Error restocking: \(error)")
            }
        }
    }
    
    public func deleteMedication(onDeleted: @escaping () -> Void) {
        Task {
            do {
                for reminder in reminders {
                    try await scheduler.cancelReminder(id: reminder.id)
                }
                try await repo.deleteMedication(id: medId)
                onDeleted()
            } catch {
                print("Error deleting medication: \(error)")
            }
        }
    }
    
    public func deleteReminder(reminderId: Int64) {
        Task {
            do {
                try await repo.deleteReminder(id: reminderId)
                try await scheduler.cancelReminder(id: reminderId)
            } catch {
                print("Error deleting reminder: \(error)")
            }
        }
    }
    
    public func addOrUpdateReminder(reminderId: Int64, minutesOfDay: Int, daysOfWeekMask: Int, enabled: Bool) {
        Task {
            do {
                let id = try await repo.upsertReminder(id: reminderId, medId: medId, minutesOfDay: minutesOfDay, daysOfWeekMask: daysOfWeekMask, enabled: enabled)
                if enabled {
                    try await scheduler.scheduleReminder(id: id)
                } else {
                    try await scheduler.cancelReminder(id: id)
                }
            } catch {
                print("Error saving reminder: \(error)")
            }
        }
    }
}
