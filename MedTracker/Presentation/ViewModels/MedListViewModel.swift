import Foundation
import Combine

@MainActor
public class MedListViewModel: ObservableObject {
    @Published public var meds: [Medication] = []
    @Published public var searchQuery: String = ""
    @Published public var isLoading: Bool = false
    
    private let repo: MedRepository
    private var cancellables = Set<AnyCancellable>()
    
    public init(repo: MedRepository) {
        self.repo = repo
        self.isLoading = true
        
        Publishers.CombineLatest(repo.observeMeds(), $searchQuery)
            .map { meds, query -> [Medication] in
                if query.trimmingCharacters(in: .whitespaces).isEmpty {
                    return meds
                } else {
                    return meds.filter { $0.name.localizedCaseInsensitiveContains(query) }
                }
            }
            .receive(on: RunLoop.main)
            .sink { [weak self] filteredMeds in
                self?.meds = filteredMeds
                self?.isLoading = false
            }
            .store(in: &cancellables)
    }
    
    public func takeDose(medId: Int64, amount: Double, timestampMs: Int64 = Int64(Date().timeIntervalSince1970 * 1000)) {
        Task {
            do {
                try await repo.takeDose(medId: medId, amount: amount, timestampMs: timestampMs)
            } catch {
                print("Failed to take dose: \(error)")
            }
        }
    }
}
