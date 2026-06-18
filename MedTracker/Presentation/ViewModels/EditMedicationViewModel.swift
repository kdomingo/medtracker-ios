import Foundation
import Combine

@MainActor
public class EditMedicationViewModel: ObservableObject {
    @Published public var existing: Medication? = nil
    @Published public var isLoading: Bool = false
    @Published public var nameInput: String = ""
    @Published public var suggestions: [MedicationSuggestion] = []
    
    private let medId: Int64?
    private let repo: MedRepository
    private let suggestionRepo: SuggestionRepository
    private let scheduler: ReminderScheduler
    private var cancellables = Set<AnyCancellable>()
    
    public init(medId: Int64? = nil, repo: MedRepository, suggestionRepo: SuggestionRepository, scheduler: ReminderScheduler) {
        self.medId = medId
        self.repo = repo
        self.suggestionRepo = suggestionRepo
        self.scheduler = scheduler
        self.isLoading = medId != nil
        
        if let id = medId {
            repo.observeMed(id: id)
                .receive(on: RunLoop.main)
                .sink { [weak self] med in
                    self?.existing = med
                    self?.isLoading = false
                    if let med = med, self?.nameInput.isEmpty == true {
                        self?.nameInput = med.name
                    }
                }
                .store(in: &cancellables)
        } else {
            self.isLoading = false
        }
        
        $nameInput
            .debounce(for: .milliseconds(300), scheduler: RunLoop.main)
            .removeDuplicates()
            .sink { [weak self] query in
                guard let self = self else { return }
                if query.count < 2 {
                    self.suggestions = []
                } else {
                    Task {
                        do {
                            let results = try await self.suggestionRepo.getSuggestions(query: query)
                            await MainActor.run {
                                self.suggestions = results
                            }
                        } catch {
                            print("Error fetching suggestions: \(error)")
                        }
                    }
                }
            }
            .store(in: &cancellables)
    }
    
    public func save(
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
        onSaved: @escaping (Int64) -> Void
    ) {
        Task {
            do {
                let id = try await repo.saveMedication(
                    id: medId ?? 0,
                    name: name,
                    doseAmount: doseAmount,
                    doseUnit: doseUnit,
                    frequency: frequency,
                    hourlyInterval: hourlyInterval,
                    dailyInterval: dailyInterval,
                    notes: notes,
                    currentLevel: currentLevel,
                    lowLevelThreshold: lowLevelThreshold,
                    colorArgb: colorArgb,
                    nowEpochMs: Int64(Date().timeIntervalSince1970 * 1000)
                )
                try await scheduler.rescheduleAllEnabled()
                onSaved(id)
            } catch {
                print("Error saving medication: \(error)")
            }
        }
    }
}
